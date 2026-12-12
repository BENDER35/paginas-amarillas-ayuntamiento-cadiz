# Páginas Amarillas del Ayuntamiento de Cádiz

Buscador de consola para localizar **datos de contacto y personas de referencia** del
Ayuntamiento de Cádiz: concejalías, empresas municipales (Aguas de Cádiz, Onda Cádiz,
Eléctrica de Cádiz, PROCASA, Cádiz 2000…), entidades autónomas (IMD, IFEF, Fundación de
la Mujer), servicios esenciales y oficinas municipales.

> ⚠️ **Verifica siempre los datos en la web oficial** ([cadiz.es](https://www.cadiz.es) /
> [transparencia.cadiz.es](https://transparencia.cadiz.es)) antes de un uso oficial.
> Los registros incluyen la columna `fuente`. No contiene datos personales privados:
> solo cargos públicos, teléfonos de centralita/servicios y webs institucionales.

🌐 Idiomas: [Español](README.md) · [English](README_english.md) · [Euskera](README_euskera.md) · [Bable/asturianu](README_bable.md)
📖 Guía didáctica: [Español](Guia_espanol.md) · [English](Guia_english.md) · [Euskera](Guia_euskera.md) · [Bable](Guia_bable.md)

## Dos versiones, mismos datos

| Plataforma | Tecnología | Carpeta | Ejecutable en la release |
|---|---|---|---|
| **Linux** | Java 17+ (probado con OpenJDK 25) | `java/` | `PaginasAmarillasCadiz.jar` |
| **Windows** | C# / .NET 10 | `dotnet/PaginasAmarillasAytoCadiz/` | `PaginasAmarillasAytoCadiz.exe` (win-x64) |

Ambas leen el **mismo** fichero `datos_contactos.csv` (punto y coma, UTF-8), así que
corriges un dato una sola vez y vale para los dos programas.

## Uso rápido

**Linux (Java)**
```bash
./paginas-amarillas-cadiz.sh                  # menú interactivo
./paginas-amarillas-cadiz.sh --listar
./paginas-amarillas-cadiz.sh --buscar movilidad
```

**Windows (.NET)**
```bat
buscar-cadiz.cmd                               :: menú interactivo
buscar-cadiz.cmd --buscar movilidad
PaginasAmarillasAytoCadiz.exe --persona "Bruno Gonzalez"
```

**Sin acentos también funciona**: `cadiz`, `policia`, `informacion` encuentran
Cádiz, Policía e información igual (búsqueda normalizada).

## Opciones (idénticas en Java y .NET)

```
(sin opciones)          Menú interactivo
--listar | -l           Listar todos los contactos
--buscar <texto> | -b   Buscar en todos los campos
--categoria <texto>     Filtrar por categoría/tipo (Deportes, Cultura, Empresa municipal…)
--persona <texto>       Buscar por persona de referencia o cargo
--telefono <texto>      Buscar por teléfono (ej.: 956)
--detalle <id>          Mostrar un registro por su número
--exportar <fmt> <ruta> Exportar el resultado: txt | csv | json | vcf (tarjeta de contactos)
--csv <ruta>            Usar otro fichero de datos
--probar | --test       Prueba automática interna (PASS/FAIL)
--version | -v          Versión
--ayuda | -h            Ayuda
```

Códigos de salida: `0` ✅ encontrado · `1` 🔍 sin resultados · `2` ❌ error de uso.
Ideal para scripts: `programa --buscar turismo || echo "no está"`.

## Compilar desde el código fuente

```bash
bash scripts/compilar.sh     # genera dist/PaginasAmarillasCadiz.jar y el .exe win-x64
bash tests/probar.sh         # batería completa de pruebas (Java + .NET)
```

## Estructura

```
datos_contactos.csv                  Datos (fuente única, editable a mano)
java/PaginasAmarillasCadiz.java      Versión Linux (un solo fichero, sin dependencias)
dotnet/PaginasAmarillasAytoCadiz/    Versión Windows (.NET 10, consola C#)
paginas-amarillas-cadiz.sh           Lanzador Linux
buscar-cadiz.cmd / .ps1              Lanzadores Windows
scripts/compilar.sh                  Compilación de ambas versiones
scripts/mirror_push.sh / mirror_sync.sh  Espejo GitHub ⇄ GitLab
tests/probar.sh                      Pruebas automáticas
.github/workflows/mirror-a-gitlab.yml, .gitlab-ci.yml   Espejo automático en CI
```

## Espejo GitHub ⇄ GitLab (bidireccional automático)

- 🌐 GitHub: https://github.com/BENDER35/paginas-amarillas-ayuntamiento-cadiz
- 🦊 GitLab: https://gitlab.com/BENDER_5000/paginas-amarillas-ayuntamiento-cadiz
- Cada push en un lado se refleja en el otro con `git push --mirror` (GitHub Actions
  y GitLab CI). Como un espejo de referencias **no crea commits nuevos**, no hay bucles.
- En local: `scripts/mirror_sync.sh` sincroniza en ambos sentidos (fusiona si divergen).
- Detalle, secretos necesarios y verificación: ver `Guia_espanol.md` §9 y `docs/MIRROR_VERIFICACION.md`.

## Añadir o corregir un contacto

Edita `datos_contactos.csv` con un editor de texto (columnas separadas por `;`):
`id;nombre;tipo;categoria;persona_referencia;cargo;telefono;email;direccion;web;horario;notas;fuente`
Guarda en UTF-8 y listo: las dos versiones lo verán al instante. Ver la guía §6.

## Licencia

MIT — ver `LICENSE`. Proyecto ciudadano de ayuda; no es un producto oficial del
Ayuntamiento de Cádiz. Marcas y nombres institucionales pertenecen a sus titulares.

<!-- PLATAFORMAS:INICIO -->
## Plataformas: Windows · Android (APK) · Termux y espejo GitHub <-> GitLab

| Plataforma | Versión en este repo | Uso |
|---|---|---|
| Linux | Programa principal del repo (`paginas-amarillas-cadiz.sh`) | Ejecuta el programa como indica el README principal |
| Windows | `windows/paginas-amarillas-ayuntamiento-cadiz.cmd` / `windows/paginas-amarillas-ayuntamiento-cadiz.ps1`, o el proyecto .NET: `dotnet/PaginasAmarillasAytoCadiz/PaginasAmarillasAytoCadiz.csproj` | `powershell -ExecutionPolicy Bypass -File windows\paginas-amarillas-ayuntamiento-cadiz.ps1 --list` · `windows\paginas-amarillas-ayuntamiento-cadiz.cmd` |
| Android (APK) | `android/paginas-amarillas-ayuntamiento-cadiz.apk` (WebView + puente a Termux) | Instala el APK y pulsa «Ejecutar en Termux» (requiere Termux de F-Droid) |
| Termux | `termux/paginas-amarillas-ayuntamiento-cadiz.sh` | `bash termux/paginas-amarillas-ayuntamiento-cadiz.sh --install` · `bash termux/paginas-amarillas-ayuntamiento-cadiz.sh --list` · `bash termux/paginas-amarillas-ayuntamiento-cadiz.sh --run 1` |

- **Espejo bidireccional automático:** GitHub: https://github.com/BENDER35/paginas-amarillas-ayuntamiento-cadiz · GitLab: https://gitlab.com/BENDER_5000/paginas-amarillas-ayuntamiento-cadiz
- GitLab → GitHub: *push mirror* nativo de GitLab (Settings → Repository → Mirroring) + respaldo `mirror-pull-gitlab.yml`.
- GitHub → GitLab: workflow `mirror-to-gitlab.yml` + `scripts/mirror.sh --to gitlab` (sin `--force`; si diverge, avisa).
- Verificar sin escribir: `bash scripts/mirror.sh --to gitlab --verify` y `bash scripts/mirror.sh --to github --verify`.
- Detalle completo y comandos de compilación: [`PLATAFORMAS.md`](PLATAFORMAS.md).
<!-- PLATAFORMAS:FIN -->
