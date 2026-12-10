# Tutorial Guide — Yellow Pages of the Cádiz City Council

A step-by-step guide for beginners. Exercises 🧪 and troubleshooting 🔧 are at the end.
Other versions: [Español](Guia_espanol.md) · [Euskera](Guia_euskera.md) · [Bable](Guia_bable.md).

---

## 1. What is this program?

It is a **command-line phone book** for the Cádiz City Council. Instead of opening
dozens of web pages, you type a word (`movilidad`, `deportes`, a name…) and it
instantly shows: organisation, reference person and office, phone, e-mail,
address, website, opening hours and notes.

- Works **offline**: the data lives in `datos_contactos.csv`.
- There are **twin versions**: Java for Linux and .NET (C#) for Windows, with the
  same commands. Read your system's section.
- ⚠️ The data is **public and indicative** (official cadiz.es website, checked on
  2026-12-10). Confirm anything official at [www.cadiz.es](https://www.cadiz.es).
  Never put private data in the CSV.

## 2. Requirements

| | Linux (Java) | Windows (.NET) |
|---|---|---|
| You need | Java 17 or later (`java -version`) | Windows 10/11. With the release `.exe`, **nothing else**. To build: .NET SDK 10 |
| To compile | `javac` (in the JDK) | `dotnet` in a terminal |

Not sure you have Java? Open a terminal and type `java -version`. If it says
“command not found”, install `default-jdk` (Ubuntu/Debian: `sudo apt install default-jdk`)
or run the release `.jar` with any Java ≥17.

## 3. Installation

### Option A — downloaded release (easiest)
1. Download the release ZIP (`PaginasAmarillasAytoCadiz-v1.0.0.zip`).
2. Unzip it anywhere (e.g. `~/Documentos/paginas-amarillas-ayuntamiento-cadiz`).
3. **Important:** keep `datos_contactos.csv` next to the executables (it already is).

### Option B — from source (GitHub/GitLab)
```bash
git clone https://github.com/BENDER35/paginas-amarillas-ayuntamiento-cadiz.git
cd paginas-amarillas-ayuntamiento-cadiz
bash scripts/compilar.sh        # creates dist/*.jar and the Windows .exe
```

## 4. Using it on Linux (Java)

```bash
./paginas-amarillas-cadiz.sh                  # interactive menu
./paginas-amarillas-cadiz.sh --listar         # show all 30 records
./paginas-amarillas-cadiz.sh --buscar movilidad
./paginas-amarillas-cadiz.sh --persona "Bruno Gonzalez"
./paginas-amarillas-cadiz.sh --categoria Deportes
./paginas-amarillas-cadiz.sh --telefono 956
./paginas-amarillas-cadiz.sh --detalle 17     # Aguas de Cádiz
```
Without the launcher: `javac -encoding UTF-8 -d java java/PaginasAmarillasCadiz.java`, then
`java -cp java PaginasAmarillasCadiz --buscar turismo`.
With the jar: `java -jar dist/PaginasAmarillasCadiz.jar --listar`.

## 5. Using it on Windows (.NET)

```bat
buscar-cadiz.cmd                              :: interactive menu
buscar-cadiz.cmd --buscar movilidad
buscar-cadiz.ps1 --persona "Martin Vila"      :: from PowerShell
PaginasAmarillasAytoCadiz.exe --listar        :: release executable
```
From source: open a terminal in `dotnet\PaginasAmarillasAytoCadiz` and run
`dotnet run -- --buscar deportes`.

## 6. Understanding and editing the data (datos_contactos.csv)

Each line is one record; columns are separated by `;` (semicolon):
```
id;nombre;tipo;categoria;persona_referencia;cargo;telefono;email;direccion;web;horario;notas;fuente
17;Aguas de Cádiz;Empresa municipal;Agua;Gerencia de Aguas de Cádiz;Empresa municipal de aguas;956 241 000…;…;Cádiz;https://www.aguasdecadiz.es;…;…;aguasdecadiz.es y cadiz.es
```
To add a contact: copy a line, give it a new `id` (30, 31…), fill in the fields and
save as **UTF-8**. Do not use `;` inside a field; use commas. It is searchable at once.

Tip: search **ignores case and accents**: `CADIZ` = `Cádiz` = `cadiz`.

## 7. Exporting results

```bash
./paginas-amarillas-cadiz.sh --buscar Cadiz --exportar json resultados.json
./paginas-amarillas-cadiz.sh --categoria Cultura --exportar vcf cultura.vcf
buscar-cadiz.cmd --exportar csv todos.csv
```
Formats: `txt` (records), `csv` (spreadsheet), `json` (for other apps) and `vcf`
(contact cards you can import into your phone/address book). Put a filter first to
export only that filter's results.

## 8. Testing that it works

```bash
./paginas-amarillas-cadiz.sh --probar     # quick built-in test
bash tests/probar.sh                      # full Java + .NET suite
```
It must end with `RESULTADO: TODO CORRECTO ✔`. On Windows the `.exe` also has
`--probar` (verified by running the Windows binary under Wine).

## 9. GitHub ⇄ GitLab: automatic bidirectional mirror

The project lives in two places at once and **they sync themselves**:
GitHub (`BENDER35/paginas-amarillas-ayuntamiento-cadiz`) and GitLab
(`BENDER_5000/paginas-amarillas-ayuntamiento-cadiz`).

- **In the cloud:** a push to GitHub triggers `.github/workflows/mirror-a-gitlab.yml`
  (uses the `GITLAB_MIRROR_TOKEN` secret) and a push to GitLab triggers the
  `mirror-a-github` job in `.gitlab-ci.yml` (uses the `GITHUB_TOKEN` variable).
  Both run `git push --mirror`: they copy branches and tags **without creating
  commits**, so no infinite loops form (the other side already has that commit).
  In addition, `.github/workflows/espejo-gitlab-a-github-programado.yml` runs every
  15 minutes and mirrors to GitHub whatever GitLab has extra (fast-forward only;
  on divergence it touches nothing). So the mirror works even if the GitLab CI
  runner quota is exhausted.
- **On your machine:** `bash scripts/mirror_push.sh` (push to both) and
  `bash scripts/mirror_sync.sh` (bidirectional: if one side is ahead it pushes to
  the other; if both have new commits it merges and pushes the result).
- **Setting up a fresh clone:** add both remotes and the secrets:
  ```bash
  git remote add origin https://github.com/BENDER35/paginas-amarillas-ayuntamiento-cadiz.git
  git remote add gitlab https://gitlab.com/BENDER_5000/paginas-amarillas-ayuntamiento-cadiz.git
  ```
  GitHub → Settings → *Secrets and variables → Actions*: `GITLAB_MIRROR_TOKEN`
  (a GitLab token with `api`/`write_repository` scope).
  GitLab → Settings → *CI/CD → Variables*: `GITHUB_TOKEN` (a GitHub PAT with the
  `repo` scope, masked). If a secret is missing, the mirror is skipped with a
  warning (CI does not fail).
- **Verifying:** make a commit on one side, watch the other side's action/pipeline
  and compare the SHA (`git ls-remote https://github.com/…` vs `…gitlab.com/…`).
  Verification log for this release: `docs/MIRROR_VERIFICACION.md`.

## 10. Exercises 🧪 (to practise)

1. List everything and count the municipal companies (`--categoria "Empresa municipal"`).
2. Find the reference person for Mobility. What office do they hold?
3. Search for `informacion` without accent. Does it work? Why?
4. Export the Culture records to VCF and import them into your phone.
5. Add a made-up practice contact (id 99), search for it, then delete it.
6. Make a test commit only on GitLab and check it arrives on GitHub by itself.
7. Run `--buscar zzzznoexiste`: it exits with code 1. Use that in a script `if`.

## 11. Troubleshooting 🔧

| Symptom | Fix |
|---|---|
| `java: command not found` | Install a JDK ≥17 (`sudo apt install default-jdk`) |
| `javac` missing but `java` present | You lack the JDK's compiler: install `default-jdk` or use the `.jar` |
| “datos_contactos.csv not found” | Run from the project folder or copy the CSV next to the program; or `--csv path/to/file.csv` |
| Accents look wrong (`Ã¡`) | Save the CSV as **UTF-8** and use a UTF-8 terminal |
| Windows: “dotnet is not recognized” | Install the .NET SDK 10 from https://dotnet.microsoft.com, or use the release `.exe` |
| SmartScreen blocks the `.exe` | “More info → Run anyway” (unsigned binary, normal for free projects) |
| The mirror does not sync | Check the `GITLAB_MIRROR_TOKEN` / `GITHUB_TOKEN` secrets (§9) and try `scripts/mirror_sync.sh` |
| `--buscar` finds nothing | Try a shorter word (e.g. `turismo` instead of `oficina municipal de turismo`); accents do not matter |

## 12. Quick glossary

- **CSV**: text file with `;`-separated columns. The phone book lives here.
- **Jar**: portable Java executable (`.jar`); run with `java -jar`.
- **Mirror**: automatic copy of a repository on another site.
- **Switchboard (centralita)**: main phone number (956 241 000) that routes you to each service.
- **Reference person**: the public office-holder responsible for that service.
