# Yellow Pages of the Cádiz City Council

A command-line search tool for the **contact details and reference people** of the
Cádiz City Council (Ayuntamiento de Cádiz): departments, municipal companies
(Aguas de Cádiz, Onda Cádiz, Eléctrica de Cádiz, PROCASA, Cádiz 2000…), autonomous
bodies (IMD, IFEF, Fundación de la Mujer), essential services and municipal offices.

> ⚠️ **Always verify the data on the official websites**
> ([cadiz.es](https://www.cadiz.es) / [transparencia.cadiz.es](https://transparencia.cadiz.es))
> before any official use. Every record carries a `fuente` (source) column.
> No private personal data: only public office-holders, switchboard/service
> numbers and institutional websites.

🌐 Languages: [Español](README.md) · [English](README_english.md) · [Euskera](README_euskera.md) · [Bable/asturianu](README_bable.md)
📖 Tutorial guide: [Español](Guia_espanol.md) · [English](Guia_english.md) · [Euskera](Guia_euskera.md) · [Bable](Guia_bable.md)

## Two versions, one dataset

| Platform | Technology | Folder | Release executable |
|---|---|---|---|
| **Linux** | Java 17+ (tested with OpenJDK 25) | `java/` | `PaginasAmarillasCadiz.jar` |
| **Windows** | C# / .NET 10 | `dotnet/PaginasAmarillasAytoCadiz/` | `PaginasAmarillasAytoCadiz.exe` (win-x64) |

Both read the **same** `datos_contactos.csv` (semicolon-separated, UTF-8), so you
fix a detail once and both programs see it.

## Quick start

**Linux (Java)**
```bash
./paginas-amarillas-cadiz.sh                  # interactive menu
./paginas-amarillas-cadiz.sh --listar
./paginas-amarillas-cadiz.sh --buscar movilidad
```

**Windows (.NET)**
```bat
buscar-cadiz.cmd                               :: interactive menu
buscar-cadiz.cmd --buscar movilidad
PaginasAmarillasAytoCadiz.exe --persona "Bruno Gonzalez"
```

**Accents are optional**: `cadiz`, `policia`, `informacion` match Cádiz, Policía
and información (the search is accent- and case-insensitive).

## Options (identical in Java and .NET)

```
(no options)            Interactive menu
--listar | -l           List all contacts
--buscar <text> | -b    Search every field
--categoria <text>      Filter by category/type (Deportes, Cultura, Empresa municipal…)
--persona <text>        Search by reference person or office
--telefono <text>       Search by phone (e.g.: 956)
--detalle <id>          Show one record by its number
--exportar <fmt> <path> Export the result: txt | csv | json | vcf (contact cards)
--csv <path>            Use a different data file
--probar | --test       Built-in self-test (PASS/FAIL)
--version | -v          Version
--ayuda | -h            Help
```

Exit codes: `0` ✅ found · `1` 🔍 no results · `2` ❌ usage error — script-friendly:
`program --buscar turismo || echo "not listed"`.

## Build from source

```bash
bash scripts/compilar.sh     # builds dist/PaginasAmarillasCadiz.jar and the win-x64 .exe
bash tests/probar.sh         # full test suite (Java + .NET)
```

## Layout

```
datos_contactos.csv                  Data (single editable source)
java/PaginasAmarillasCadiz.java      Linux version (one file, no dependencies)
dotnet/PaginasAmarillasAytoCadiz/    Windows version (C# .NET 10 console)
paginas-amarillas-cadiz.sh           Linux launcher
buscar-cadiz.cmd / .ps1              Windows launchers
scripts/compilar.sh                  Builds both versions
scripts/mirror_push.sh / mirror_sync.sh  GitHub ⇄ GitLab mirror helpers
tests/probar.sh                      Automated tests
.github/workflows/mirror-a-gitlab.yml, .gitlab-ci.yml   Automatic CI mirror
```

## GitHub ⇄ GitLab bidirectional mirror

- 🌐 GitHub: https://github.com/BENDER35/paginas-amarillas-ayuntamiento-cadiz
- 🦊 GitLab: https://gitlab.com/BENDER_5000/paginas-amarillas-ayuntamiento-cadiz
- Every push on either side is mirrored to the other with `git push --mirror`
  (GitHub Actions + GitLab CI). Mirroring refs creates **no new commits**, so no loops.
- Locally: `scripts/mirror_sync.sh` syncs both ways (merges if they diverged).
- Secrets, setup and verification: see `Guia_english.md` §9 and `docs/MIRROR_VERIFICACION.md`.

## Adding or fixing a contact

Edit `datos_contactos.csv` in a text editor (columns separated by `;`):
`id;nombre;tipo;categoria;persona_referencia;cargo;telefono;email;direccion;web;horario;notas;fuente`
Save as UTF-8 — both programs pick it up immediately. See the guide §6.

## Licence

MIT — see `LICENSE`. A citizen help project; not an official product of the
Cádiz City Council.

---

## Legal notice

- **Unofficial nature:** This is a citizen, information-only initiative, with no affiliation to the administration, body or company whose data are collected here. It is not an official service or processing channel.
- **Accuracy and updates:** The data come from public, official sources where stated, but may contain errors or become outdated without prior notice. Always verify the information at the official source before any official or relevant use.
- **Personal data:** Only public contact data are included (public offices, switchboard/service phone numbers and institutional websites). If you are an affected person and wish to request correction, updating or deletion of your data, please open an issue in this repository or contact the project owner. Processing complies with Regulation (EU) 2016/679 (GDPR) and Spanish Organic Law 3/2018 (LOPDGDD).
- **Intellectual property and reuse:** The code is distributed under the licence stated in `LICENSE`, if any. Third-party data and content belong to their respective owners and must be reused in accordance with the terms published by each source (for example, open data terms or the ODbL licence where applicable).
- **Liability:** The author is not liable for how the information is used, for damage arising from decisions based on it, or for the content of linked sites. Using this project implies acceptance of this notice.
- **Emergencies and submitting CVs:** Do not use the phone numbers, email addresses or postal addresses in this directory for emergencies or to send your CV to the human resources department of any body or company listed here. In an emergency call 112 or contact the relevant official service directly, and to submit your CV use only the official employment channels of each body or company. This project is only an information directory and is not an official channel for assistance, processing or staff recruitment.

<!-- email-linkedin-v1.1.0 -->
## Search by email and LinkedIn (v1.1.0, 2026-12-13)

Every database in this series supports searching by email address and by LinkedIn account. Common dependency-free tool:

```bash
python3 buscar_contactos.py --email text
python3 buscar_contactos.py --linkedin company
python3 buscar_contactos.py --con-email
python3 buscar_contactos.py --con-linkedin
```

The `email_verificacion` column shows each email's status (`ok_mx`, `sintaxis_ok_sin_mx`, `sintaxis_invalida`, `sin_correo_publicado`) and the `linkedin` column holds the verified corporate page when one exists. Per-repository detail: `VERIFICACION_EMAIL_LINKEDIN_2026-12-13.md`.
