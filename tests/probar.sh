#!/bin/bash
# Prueba automática: Java (Linux) y .NET (donde haya SDK). Sale con código !=0 si algo falla.
set -u
DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$DIR"
export PAGINAS_CADIZ_CSV="$DIR/datos_contactos.csv"
FALLOS=0
LOG=/tmp/paginas-prueba.log

ok()   { echo "PASS $1"; }
fail() { echo "FAIL $1"; sed 's/^/    /' "$LOG" 2>/dev/null | head -n 20; FALLOS=$((FALLOS+1)); }

# ejecuta <nombre> <comando...>
ejecuta() { local n="$1"; shift; if "$@" >"$LOG" 2>&1; then ok "$n"; else fail "$n"; fi; }
# ejecuta_grep <nombre> <patron> <comando...>
ejecuta_grep() { local n="$1" p="$2"; shift 2; if "$@" >"$LOG" 2>&1 && grep -qi "$p" "$LOG"; then ok "$n"; else fail "$n"; fi; }

echo "== Compilar Java =="
javac -encoding UTF-8 -d java java/PaginasAmarillasCadiz.java >"$LOG" 2>&1 || fail "compilar Java"

ejecuta       "java --version" java -cp java PaginasAmarillasCadiz --version
ejecuta       "java --probar (interna)" java -cp java PaginasAmarillasCadiz --probar
ejecuta       "java --listar" java -cp java PaginasAmarillasCadiz --listar
ejecuta_grep  "java --buscar movilidad" "Movilidad" java -cp java PaginasAmarillasCadiz --buscar movilidad
ejecuta       "java --buscar DEPORTES (mayúsculas)" java -cp java PaginasAmarillasCadiz --buscar DEPORTES
ejecuta_grep  "java --persona 'Bruno Gonzalez' (sin acento)" "Bruno González" java -cp java PaginasAmarillasCadiz --persona "Bruno Gonzalez"
ejecuta       "java --categoria Cultura" java -cp java PaginasAmarillasCadiz --categoria Cultura
ejecuta       "java --telefono 956" java -cp java PaginasAmarillasCadiz --telefono 956
ejecuta_grep  "java --detalle 1" "San Juan de Dios" java -cp java PaginasAmarillasCadiz --detalle 1
ejecuta       "java exportar json" java -cp java PaginasAmarillasCadiz --buscar Cadiz --exportar json /tmp/paginas-cadiz.json
if [ -s /tmp/paginas-cadiz.json ] && grep -q nombre /tmp/paginas-cadiz.json; then ok "json contiene datos"; else echo "FAIL json contiene datos"; FALLOS=$((FALLOS+1)); fi
ejecuta       "java exportar vcf" java -cp java PaginasAmarillasCadiz --exportar vcf /tmp/paginas-cadiz.vcf
if grep -q VCARD /tmp/paginas-cadiz.vcf 2>/dev/null; then ok "vcf contiene VCARD"; else echo "FAIL vcf contiene VCARD"; FALLOS=$((FALLOS+1)); fi

java -cp java PaginasAmarillasCadiz --buscar zzzznoexiste >"$LOG" 2>&1; [ $? -eq 1 ] && ok "java sin resultados -> sale 1" || fail "java sin resultados -> sale 1"
java -cp java PaginasAmarillasCadiz --inventado >"$LOG" 2>&1;        [ $? -eq 2 ] && ok "java opción desconocida -> sale 2" || fail "java opción desconocida -> sale 2"
printf '1\n0\n' | java -cp java PaginasAmarillasCadiz >"$LOG" 2>&1;  [ $? -eq 0 ] && ok "java interactivo (tubería 1+0)" || fail "java interactivo (tubería 1+0)"
ejecuta       "lanzador paginas-amarillas-cadiz.sh" ./paginas-amarillas-cadiz.sh --buscar Turismo

if command -v dotnet >/dev/null 2>&1; then
  echo "== .NET =="
  ejecuta "dotnet build" dotnet build dotnet/PaginasAmarillasAytoCadiz/PaginasAmarillasAytoCadiz.csproj --nologo -v q
  ejecuta       "dotnet --probar (interna)" dotnet run --project dotnet/PaginasAmarillasAytoCadiz/PaginasAmarillasAytoCadiz.csproj --no-build -- --probar
  ejecuta_grep  "dotnet --buscar movilidad" "Movilidad" dotnet run --project dotnet/PaginasAmarillasAytoCadiz/PaginasAmarillasAytoCadiz.csproj --no-build -- --buscar movilidad
  ejecuta       "dotnet --persona 'Martin Vila'" dotnet run --project dotnet/PaginasAmarillasAytoCadiz/PaginasAmarillasAytoCadiz.csproj --no-build -- --persona "Martin Vila"
  ejecuta       "dotnet --listar" dotnet run --project dotnet/PaginasAmarillasAytoCadiz/PaginasAmarillasAytoCadiz.csproj --no-build -- --listar
  ejecuta       "dotnet exportar json" dotnet run --project dotnet/PaginasAmarillasAytoCadiz/PaginasAmarillasAytoCadiz.csproj --no-build -- --exportar json /tmp/paginas-cadiz-dotnet.json
else
  echo "AVISO: dotnet no está instalado; se omite .NET."
fi

echo
if [ "$FALLOS" -eq 0 ]; then echo "RESULTADO: TODO CORRECTO ✔"; else echo "RESULTADO: $FALLOS FALLO(S) ✘"; exit 1; fi
