# Gida didaktikoa — Cádizko Udalaren Orri Horiak

Urratsez urratseko gida, hasiberrientzat. Amaieran praktikak 🧪 eta arazoak konpontzeko
atal 🔧 dituzu. Beste bertsioak: [Gaztelania](Guia_espanol.md) · [English](Guia_english.md) ·
[Bable](Guia_bable.md).

---

## 1. Zer da programa hau?

Cádizko Udalaren **kontsolako telefono-agenda** bat da. Dozenaka web-orri ireki beharrean,
hitz bat idazten duzu (`movilidad`, `deportes`, izen bat…) eta berehala erakusten dizu:
erakundea, erreferentziako pertsona eta kargua, telefonoa, posta elektronikoa,
helbidea, webgunea, ordutegia eta oharrak.

- **Internetik gabe** funtzionatzen du: datuak `datos_contactos.csv`-n daude.
- **Biki-bertsioak** daude: Java Linuxerako eta .NET (C#) Windowserako, komando berdinak.
  Irakur ezazu zure sistemaren atala.
- ⚠️ Datuak **publikoak eta orientagarriak** dira (cadiz.es webgune ofiziala,
  2026-12-10an kontsultatua). Izapide ofizial baterako, baieztatu
  [www.cadiz.es](https://www.cadiz.es)-n. Ez sartu inoiz datu pribaturik CSVaren barruan.

## 2. Baldintzak

| | Linux (Java) | Windows (.NET) |
|---|---|---|
| Behar duzu | Java 17 edo berriagoa (`java -version`) | Windows 10/11. Releaseko `.exe`arekin, **ez beste ezer**. Konpilatzeko: .NET SDK 10 |
| Konpilatzeko | `javac` (JDKaren barruan) | `dotnet` terminalean |

Ez dakizu Java duzun? Ireki terminala eta idatzi `java -version`. «Command not found»
badator, instalatu `default-jdk` (Ubuntu/Debian: `sudo apt install default-jdk`)
edo erabili releaseko `.jar`-a Java ≥17 edonorekin.

## 3. Instalazioa

### A aukera — deskargatutako releasea (errazena)
1. Deskargatu releaseko ZIPa (`PaginasAmarillasAytoCadiz-v1.0.0.zip`).
2. Deskonprimitu nahi duzun lekuan (ad.: `~/Documentos/paginas-amarillas-ayuntamiento-cadiz`).
3. **Garrantzitsua:** utzi `datos_contactos.csv` exekutagarrien ondoan (horrela dator).

### B aukera — kodetik (GitHub/GitLab)
```bash
git clone https://github.com/BENDER35/paginas-amarillas-ayuntamiento-cadiz.git
cd paginas-amarillas-ayuntamiento-cadiz
bash scripts/compilar.sh        # dist/*.jar eta Windows .exe sortzen ditu
```

## 4. Erabilera Linuxen (Java)

```bash
./paginas-amarillas-cadiz.sh                  # menu interaktiboa
./paginas-amarillas-cadiz.sh --listar         # 30 fitxa guztiak ikusi
./paginas-amarillas-cadiz.sh --buscar movilidad
./paginas-amarillas-cadiz.sh --persona "Bruno Gonzalez"
./paginas-amarillas-cadiz.sh --categoria Deportes
./paginas-amarillas-cadiz.sh --telefono 956
./paginas-amarillas-cadiz.sh --detalle 17     # Aguas de Cádiz
```
Abiarazlerik gabe: `javac -encoding UTF-8 -d java java/PaginasAmarillasCadiz.java` eta
gero `java -cp java PaginasAmarillasCadiz --buscar turismo`.
Jar-arekin: `java -jar dist/PaginasAmarillasCadiz.jar --listar`.

## 5. Erabilera Windowsean (.NET)

```bat
buscar-cadiz.cmd                              :: menu interaktiboa
buscar-cadiz.cmd --buscar movilidad
buscar-cadiz.ps1 --persona "Martin Vila"      :: PowerShell-etik
PaginasAmarillasAytoCadiz.exe --listar        :: releaseko exekutagarria
```
Kodetik: ireki terminal bat `dotnet\PaginasAmarillasAytoCadiz`-en eta exekutatu
`dotnet run -- --buscar deportes`.

## 6. Datuak ulertzea eta editatzea (datos_contactos.csv)

Lerro bakoitza fitxa bat da; zutabeak `;` (puntu eta koma) bereizten dira:
```
id;nombre;tipo;categoria;persona_referencia;cargo;telefono;email;direccion;web;horario;notas;fuente
17;Aguas de Cádiz;Empresa municipal;Agua;Gerencia de Aguas de Cádiz;Empresa municipal de aguas;956 241 000…;…;Cádiz;https://www.aguasdecadiz.es;…;…;aguasdecadiz.es y cadiz.es
```
Kontaktu bat gehitzeko: kopiatu lerro bat, aldatu `id` zenbaki berri batera (30, 31…),
bete eremuak eta gorde **UTF-8**-n. Ez erabili `;` eremu baten barruan; erabili komak.
Berehala bilagarria izango da.

Aholkua: bilaketak **maiuskulak eta azentuak alde batera uzten ditu**:
`CADIZ` = `Cádiz` = `cadiz`.

## 7. Emaitzak esportatzea

```bash
./paginas-amarillas-cadiz.sh --buscar Cadiz --exportar json resultados.json
./paginas-amarillas-cadiz.sh --categoria Cultura --exportar vcf cultura.vcf
buscar-cadiz.cmd --exportar csv todos.csv
```
Formatuak: `txt` (fitxak), `csv` (kalkulu-orria), `json` (beste appentzat) eta `vcf`
(mugikorrean/helbide-liburan inporta daitezkeen txartelak). Lehenago iragazki bat
jartzen baduzu, iragazki horren emaitzak bakarrik esportatuko dira.

## 8. Funtzionatzen duen egiaztatzea

```bash
./paginas-amarillas-cadiz.sh --probar     # barne-proba azkarra
bash tests/probar.sh                      # Java + .NET proba-sorta osoa
```
`RESULTADO: TODO CORRECTO ✔` amaitu behar du. Windowsean `.exe`-ak ere badu
`--probar` (Windows binarioa Wine-rekin exekutatuz egiaztatua).

## 9. GitHub ⇄ GitLab: ispilu bidirekzional automatikoa

Proiektua bi lekutan bizi da aldi berean eta **berez sinkronizatzen dira**:
GitHub (`BENDER35/paginas-amarillas-ayuntamiento-cadiz`) eta GitLab
(`BENDER_5000/paginas-amarillas-ayuntamiento-cadiz`).

- **Hodeian automatikoa:** GitHub-era bultzatze batek `.github/workflows/mirror-a-gitlab.yml`
  martxan jartzen du (`GITLAB_MIRROR_TOKEN` sekretua erabiltzen du) eta GitLab-era
  bultzatze batek `.gitlab-ci.yml`-ko `mirror-a-github` lana martxan jartzen du
  (`GITHUB_TOKEN` aldagaia erabiltzen du). Biek `git push --mirror` egiten dute:
  adarrak eta etiketak kopiatzen dituzte **commit berririk sortu gabe**, horrela ez
  dago amaierarik gabeko begiztarik (beste aldeak commit hori jada du).
  Gainera, `.github/workflows/espejo-gitlab-a-github-programado.yml` 15 minutiro
  exekutatzen da eta GitLabek soberan duena GitHub-era islatzen du (fast-forward
  bakarrik; desbideratzerik badago, ez du ezer ukitzen). Horrela ispilua funtzionatzen
  du GitLab CIko runneren kuota agortuta egon arren.
- **Zure ordenagailuan:** `bash scripts/mirror_push.sh` (bi aldeetara igo) eta
  `bash scripts/mirror_sync.sh` (bidirekzionala: alde bat aurrerago badago bestera
  bultzatzen du; biek commit berriak badituzte, fusionatu eta emaitza igotzen du).
- **Klon berrian martxan jartzea:** gehitu bi urrunekoak eta sekretuak:
  ```bash
  git remote add origin https://github.com/BENDER35/paginas-amarillas-ayuntamiento-cadiz.git
  git remote add gitlab https://gitlab.com/BENDER_5000/paginas-amarillas-ayuntamiento-cadiz.git
  ```
  GitHub → Settings → *Secrets and variables → Actions*: `GITLAB_MIRROR_TOKEN`
  (GitLab tokena, `api`/`write_repository` baimenarekin).
  GitLab → Settings → *CI/CD → Variables*: `GITHUB_TOKEN` (GitHub PAT-a, `repo`
  esparruarekin, maskaratua). Sekretu bat falta bada, ispiluak abisu batekin
  saltatzen du (CIak ez du huts egiten).
- **Egiaztatzea:** egin commit bat alde batean, ikusi bestaldeko ekintza/pipelinea
  eta konparatu SHAa (`git ls-remote https://github.com/…` vs `…gitlab.com/…`).
  Release honen egiaztapen-erregistroa: `docs/MIRROR_VERIFICACION.md`.

## 10. Praktikak 🧪

1. Zerrendatu dena eta zenbatu zenbat udal-enpresa dauden (`--categoria "Empresa municipal"`).
2. Bilatu Mugikortasuneko erreferentziako pertsona. Zein kargu du?
3. Bilatu `informacion` azenturik gabe. Funtzionatzen du? Zergatik?
4. Esportatu Kulturako fitxak VCFra eta inportatu zure mugikorrean.
5. Gehitu praktika-kontaktu asmatu bat (id 99), bilatu eta gero ezabatu.
6. Egin proba-commit bat GitLab-en bakarrik eta egiaztatu GitHub-era berez iristen dela.
7. Exekutatu `--buscar zzzznoexiste`: 1 kodearekin ateratzen da. Erabili script bateko `if`-ean.

## 11. Arazoak konpontzea 🔧

| Sintoma | Konponbidea |
|---|---|
| `java: command not found` | Instalatu JDK ≥17 (`sudo apt install default-jdk`) |
| `javac` ez dago baina `java` bai | JDK konpiladorea falta duzu: instalatu `default-jdk` edo erabili `.jar`-a |
| «ez da datos_contactos.csv aurkitu» | Exekutatu proiektuaren karpetatik edo kopiatu CSVaren programaren ondoan; edo `--csv bidea/fitxategia.csv` |
| Azentuak gaizki ateratzen dira (`Ã¡`) | Gorde CSV **UTF-8**-n eta erabili UTF-8 terminala |
| Windowsean: «dotnet ez da aitortzen» | Instalatu .NET SDK 10 https://dotnet.microsoft.com helbidetik, edo erabili releaseko `.exe`-a |
| SmartScreen-ek `.exe`-a blokeatzen du | «Informazio gehiago → Nolanahi ere exekutatu» (sinatu gabeko binarioa, librea den proiektuetan normala) |
| Ispiluak ez du sinkronizatzen | Egiaztatu `GITLAB_MIRROR_TOKEN` / `GITHUB_TOKEN` sekretuak (§9) eta probatu `scripts/mirror_sync.sh` |
| `--buscar`-ek ez du ezer aurkitzen | Probatu hitz laburrago bat (ad.: `turismo` `oficina municipal de turismo` beharrean); azentuek ez dute axola |

## 12. Glosario azkarra

- **CSV**: `;`-ez bereizitako zutabeak dituen testu-fitxategia. Agenda hemen bizi da.
- **Jar**: Java exekutagarri eramangarria (`.jar`); `java -jar`-ekin abiarazten da.
- **Ispilua (mirror)**: errepositorio baten kopia automatikoa beste gune batean.
- **Zentralita**: zerbitzu bakoitzera birbideratzen duen telefono nagusia (956 241 000).
- **Erreferentziako pertsona**: zerbitzu horren arduradun den kargu publikoa.
