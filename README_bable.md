# Páxines Amarilles del Conceyu de Cádiz

Ferramienta de consola pa buscar los **datos de contautu y persones de referencia**
del Conceyu de Cádiz: conceyalíes, empreses municipales (Aguas de Cádiz, Onda Cádiz,
Eléctrica de Cádiz, PROCASA, Cádiz 2000…), entidaes autónomes (IMD, IFEF, Fundación
de la Mujer), servicios esenciales y oficines municipales.

> ⚠️ **Verifica siempre los datos na web oficial**
> ([cadiz.es](https://www.cadiz.es) / [transparencia.cadiz.es](https://transparencia.cadiz.es))
> enantes d'un usu oficial. Cada rexistru lleva la columna `fuente` (fonte).
> Nun hai datos personales privaos: solo cargos públicos, teléfonos de centralina/
> servicios y webs institucionales.

🌐 Idiomes: [Español](README.md) · [English](README_english.md) · [Euskera](README_euskera.md) · [Bable/asturianu](README_bable.md)
📖 Guía didáctica: [Español](Guia_espanol.md) · [English](Guia_english.md) · [Euskera](Guia_euskera.md) · [Bable](Guia_bable.md)

## Dos versiones, una sola fonte de datos

| Plataforma | Teunoloxía | Carpeta | Executable na release |
|---|---|---|---|
| **Linux** | Java 17+ (probáu con OpenJDK 25) | `java/` | `PaginasAmarillasCadiz.jar` |
| **Windows** | C# / .NET 10 | `dotnet/PaginasAmarillasAytoCadiz/` | `PaginasAmarillasAytoCadiz.exe` (win-x64) |

Dambes versiones lleen el **mismu** `datos_contactos.csv` (separáu por `;`, UTF-8),
asina que corrixes un datu una vegada y val pa los dos programes.

## Usu rápidu

**Linux (Java)**
```bash
./paginas-amarillas-cadiz.sh                  # menú interactivu
./paginas-amarillas-cadiz.sh --listar
./paginas-amarillas-cadiz.sh --buscar movilidad
```

**Windows (.NET)**
```bat
buscar-cadiz.cmd                               :: menú interactivu
buscar-cadiz.cmd --buscar movilidad
PaginasAmarillasAytoCadiz.exe --persona "Bruno Gonzalez"
```

**Los acentos son opcionales**: `cadiz`, `policia`, `informacion` atopen Cádiz,
Policía ya información igual (la busca ye insensible a acentos y mayúscules).

## Opciones (idéntiques en Java y .NET)

```
(sin opciones)            Menú interactivu
--listar | -l             Llistar tolos contautos
--buscar <testu> | -b     Buscar en tolos campos
--categoria <testu>       Filtrar por categoría/tipu (Deportes, Cultura, Empresa municipal…)
--persona <testu>         Buscar por persona de referencia o cargu
--telefono <testu>        Buscar por teléfono (ex.: 956)
--detalle <id>            Amosar un rexistru pol so númberu
--exportar <fmt> <ruta>   Esportar el resultáu: txt | csv | json | vcf (tarxetes de contautus)
--csv <ruta>              Usar otru ficheru de datos
--probar | --test         Prueba automática interna (PASS/FAIL)
--version | -v            Versión
--ayuda | -h            Ayuda
```

Códigos de salida: `0` ✅ atopáu · `1` 🔍 sin resultaos · `2` ❌ error d'usu.
Ideal pa scripts: `programa --buscar turismo || echo "nun ta"`.

## Compilar dende'l códigue fonte

```bash
bash scripts/compilar.sh     # xenera dist/PaginasAmarillasCadiz.jar y el .exe win-x64
bash tests/probar.sh         # batería completa de pruebes (Java + .NET)
```

## Estructura

```
datos_contactos.csv                  Datos (fonte única editable)
java/PaginasAmarillasCadiz.java      Versión Linux (un ficheru solu, sin dependencies)
dotnet/PaginasAmarillasAytoCadiz/    Versión Windows (C# .NET 10 consola)
paginas-amarillas-cadiz.sh           Llanzador Linux
buscar-cadiz.cmd / .ps1              Llanzadores Windows
scripts/compilar.sh                  Compilación de dambes versiones
scripts/mirror_push.sh / mirror_sync.sh  Espeyu GitHub ⇄ GitLab
tests/probar.sh                      Pruebes automátiques
.github/workflows/mirror-a-gitlab.yml, .gitlab-ci.yml   Espeyu automáticu en CI
```

## Espeyu GitHub ⇄ GitLab (bidireccional automáticu)

- 🌐 GitHub: https://github.com/BENDER35/paginas-amarillas-ayuntamiento-cadiz
- 🦊 GitLab: https://gitlab.com/BENDER_5000/paginas-amarillas-ayuntamiento-cadiz
- Cada push nun llau refléxase nel otru con `git push --mirror` (GitHub Actions +
  GitLab CI). Como espellar referencies **nun crea commits nuevos**, nun hai bucles infinitos.
- En local: `scripts/mirror_sync.sh` sincroniza en dambes direcciones (fusiona si diverxen).
- Secretos, puesta en marcha y verificación: mira `Guia_bable.md` §9 y `docs/MIRROR_VERIFICACION.md`.

## Añadir o corrixir un contautu

Edita `datos_contactos.csv` nun editor de testu (columnes separaes por `;`):
`id;nombre;tipo;categoria;persona_referencia;cargo;telefono;email;direccion;web;horario;notas;fuente`
Guárdalu en UTF-8: dambes versiones lu van ver al instante. Mira la guía §6.

## Llicencia

MIT — mira `LICENSE`. Proyeutu ciudadanu d'ayuda; nun ye un productu oficial del
Conceyu de Cádiz.
