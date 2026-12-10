# Guía didáctica — Páginas Amarillas del Ayuntamiento de Cádiz

Guía paso a paso, para personas que empiezan. Al final tienes ejercicios 🧪 y un
solucionador de problemas 🔧. Otras versiones: [English](Guia_english.md) ·
[Euskera](Guia_euskera.md) · [Bable](Guia_bable.md).

---

## 1. ¿Qué es este programa?

Es una **agenda telefónica de consola** del Ayuntamiento de Cádiz. En vez de abrir
decenas de páginas web, escribes una palabra (`movilidad`, `deportes`, un nombre…)
y te muestra al instante: organismo, persona de referencia y cargo, teléfono,
e-mail, dirección, web, horario y notas.

- Funciona **sin internet**: los datos van en el fichero `datos_contactos.csv`.
- Hay **dos versiones gemelas**: Java para Linux y .NET (C#) para Windows, con las
  mismas órdenes. Lee la sección de tu sistema.
- ⚠️ Son datos **públicos y orientativos** (web oficial cadiz.es, consultada el
  2026-12-10). Antes de un trámite oficial, confírmalos en
  [www.cadiz.es](https://www.cadiz.es). Nunca metas datos privados en el CSV.

## 2. Requisitos

| | Linux (Java) | Windows (.NET) |
|---|---|---|
| Necesitas | Java 17 o posterior (`java -version`) | Windows 10/11. Si usas el `.exe` de la release, **nada más**. Si compilas, .NET SDK 10 |
| Para compilar | `javac` (incluido en el JDK) | `dotnet` en la terminal |

¿No sabes si tienes Java? Abre una terminal y escribe `java -version`. Si sale
«command not found», instala el paquete `default-jdk` (Ubuntu/Debian:
`sudo apt install default-jdk`) o usa el `.jar` de la release con cualquier Java ≥17.

## 3. Instalación

### Opción A — release descargada (lo más fácil)
1. Descarga el ZIP de la release (`PaginasAmarillasAytoCadiz-v1.0.0.zip`).
2. Descomprímelo donde quieras (p. ej. `~/Documentos/paginas-amarillas-ayuntamiento-cadiz`).
3. **Importante:** deja `datos_contactos.csv` junto a los ejecutables (ya viene así).

### Opción B — desde el código (GitHub/GitLab)
```bash
git clone https://github.com/BENDER35/paginas-amarillas-ayuntamiento-cadiz.git
cd paginas-amarillas-ayuntamiento-cadiz
bash scripts/compilar.sh        # crea dist/*.jar y el .exe de Windows
```

## 4. Uso en Linux (Java)

```bash
./paginas-amarillas-cadiz.sh                  # menú interactivo
./paginas-amarillas-cadiz.sh --listar         # ver las 30 fichas
./paginas-amarillas-cadiz.sh --buscar movilidad
./paginas-amarillas-cadiz.sh --persona "Bruno Gonzalez"
./paginas-amarillas-cadiz.sh --categoria Deportes
./paginas-amarillas-cadiz.sh --telefono 956
./paginas-amarillas-cadiz.sh --detalle 17     # Aguas de Cádiz
```
Sin lanzador: `javac -encoding UTF-8 -d java java/PaginasAmarillasCadiz.java` y luego
`java -cp java PaginasAmarillasCadiz --buscar turismo`.
Con el jar: `java -jar dist/PaginasAmarillasCadiz.jar --listar`.

## 5. Uso en Windows (.NET)

```bat
buscar-cadiz.cmd                              :: menú interactivo
buscar-cadiz.cmd --buscar movilidad
buscar-cadiz.ps1 --persona "Martin Vila"      :: desde PowerShell
PaginasAmarillasAytoCadiz.exe --listar        :: ejecutable de la release
```
Desde el código: abre una terminal en `dotnet\PaginasAmarillasAytoCadiz` y ejecuta
`dotnet run -- --buscar deportes`.

## 6. Entender y editar los datos (datos_contactos.csv)

Cada línea es una ficha; las columnas van separadas por `;` (punto y coma), así:
```
id;nombre;tipo;categoria;persona_referencia;cargo;telefono;email;direccion;web;horario;notas;fuente
17;Aguas de Cádiz;Empresa municipal;Agua;Gerencia de Aguas de Cádiz;Empresa municipal de aguas;956 241 000…;…;Cádiz;https://www.aguasdecadiz.es;…;…;aguasdecadiz.es y cadiz.es
```
Para añadir un contacto: copia una línea, cambia el `id` por uno nuevo (30, 31…),
rellena los campos y guarda **en UTF-8** (en el Bloc de notas/Gedit elige «UTF-8» al
guardar). No uses `;` dentro de un campo; usa comas. Al instante podrás buscarlo.

Truco: la búsqueda **ignora mayúsculas y acentos**: `CADIZ` = `Cádiz` = `cadiz`.

## 7. Exportar resultados

```bash
./paginas-amarillas-cadiz.sh --buscar Cadiz --exportar json resultados.json
./paginas-amarillas-cadiz.sh --categoria Cultura --exportar vcf cultura.vcf
buscar-cadiz.cmd --exportar csv todos.csv
```
Formatos: `txt` (fichas), `csv` (hoja de cálculo), `json` (para otras apps) y
`vcf` (tarjetas que se importan en el móvil/libreta de direcciones). Si pones
primero un filtro, se exporta solo ese filtro.

## 8. Probar que funciona

```bash
./paginas-amarillas-cadiz.sh --probar     # prueba interna rápida
bash tests/probar.sh                      # batería completa Java + .NET
```
Debe terminar en `RESULTADO: TODO CORRECTO ✔`. En Windows, el `.exe` también trae
`--probar` (verificado además ejecutando el binario de Windows con Wine).

## 9. GitHub ⇄ GitLab: espejo bidireccional automático

El proyecto vive en dos sitios a la vez y **se sincronizan solos**:
GitHub (`BENDER35/paginas-amarillas-ayuntamiento-cadiz`) y GitLab
(`BENDER_5000/paginas-amarillas-ayuntamiento-cadiz`).

- **Automático en la nube:** un push a GitHub dispara `.github/workflows/mirror-a-gitlab.yml`
  (usa el secreto `GITLAB_MIRROR_TOKEN`) y un push a GitLab dispara el job
  `mirror-a-github` de `.gitlab-ci.yml` (usa la variable `GITHUB_TOKEN`).
  Ambos hacen `git push --mirror`: copian ramas y tags **sin crear commits**, por eso
  no se forman bucles infinitos (el otro lado ya tiene ese mismo commit).
  Además, `.github/workflows/espejo-gitlab-a-github-programado.yml` se ejecuta cada
  15 minutos y refleja en GitHub lo que GitLab tenga de más (solo fast-forward;
  si hubiera divergencia no toca nada). Así el espejo funciona incluso si la
  cuota de runners de GitLab CI está agotada.
- **En tu ordenador:** `bash scripts/mirror_push.sh` (subir a ambos) y
  `bash scripts/mirror_sync.sh` (bidireccional: si un lado va por delante empuja al
  otro; si los dos tienen commits nuevos, los fusiona y sube el resultado).
- **Ponerlo en marcha en un clon nuevo:** añade los dos remotos y los secretos:
  ```bash
  git remote add origin https://github.com/BENDER35/paginas-amarillas-ayuntamiento-cadiz.git
  git remote add gitlab https://gitlab.com/BENDER_5000/paginas-amarillas-ayuntamiento-cadiz.git
  ```
  GitHub → Ajustes → *Secrets and variables → Actions*: `GITLAB_MIRROR_TOKEN`
  (token de GitLab con permiso `api`/`write_repository`).
  GitLab → Ajustes → *CI/CD → Variables*: `GITHUB_TOKEN` (PAT de GitHub con scope `repo`, enmascarada).
  Si un secreto falta, el espejo se omite con un aviso (la CI no falla).
- **Verificar:** haz un commit en un lado, mira la acción/pipeline del otro y compara
  el SHA (`git ls-remote https://github.com/…` vs `…gitlab.com/…`). Registro de la
  verificación de esta release: `docs/MIRROR_VERIFICACION.md`.

## 10. Ejercicios 🧪 (para practicar)

1. Lista todo y cuenta cuántas empresas municipales hay (`--categoria "Empresa municipal"`).
2. Busca a la persona de referencia de Movilidad. ¿Qué cargo tiene?
3. Busca `informacion` sin acento. ¿Funciona? ¿Por qué?
4. Exporta las fichas de Cultura a VCF e impórtalas en tu móvil.
5. Añade un contacto inventado de prácticas (id 99) y búscalo; luego bórralo.
6. Haz un commit de prueba solo en GitLab y comprueba que llega a GitHub solo.
7. Ejecuta `--buscar zzzznoexiste`: sale código 1. Úsalo en un `if` de un script.

## 11. Solucionador de problemas 🔧

| Síntoma | Solución |
|---|---|
| `java: command not found` | Instala un JDK ≥17 (`sudo apt install default-jdk`) |
| `javac` no existe pero `java` sí | Te falta el JDK (javac): instala `default-jdk` o usa el `.jar` |
| «no se encontró datos_contactos.csv» | Ejecuta desde la carpeta del proyecto o copia el CSV junto al programa; o `--csv ruta/al/fichero.csv` |
| Las tildes salen raras (`Ã¡`) | Guarda el CSV en **UTF-8** y abre la terminal con codificación UTF-8 |
| En Windows: «dotnet no se reconoce» | Instala el .NET SDK 10 desde https://dotnet.microsoft.com, o usa el `.exe` de la release |
| SmartScreen bloquea el `.exe` | «Más información → Ejecutar de todas formas» (binario sin firmar, normal en proyectos libres) |
| El espejo no sincroniza | Revisa que existan los secretos `GITLAB_MIRROR_TOKEN` / `GITHUB_TOKEN` (§9) y prueba `scripts/mirror_sync.sh` |
| `--buscar` no encuentra nada | Prueba una palabra más corta (p. ej. `turismo` en vez de `oficina municipal de turismo`); los acentos no importan |

## 12. Glosario rápido

- **CSV**: fichero de texto con columnas separadas por `;`. Aquí vive la agenda.
- **Jar**: ejecutable Java portable (`.jar`); se lanza con `java -jar`.
- **Espejo (mirror)**: copia automática de un repositorio en otro sitio.
- **Centralita**: teléfono principal (956 241 000) que deriva a cada servicio.
- **Persona de referencia**: cargo público responsable de ese servicio.
