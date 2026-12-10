# Guía didáctica — Páxines Amarilles del Conceyu de Cádiz

Guía pasu ente pasu, pa persones que empiecen. Al final tienes exercicios 🧪 y un
solucionador de problemes 🔧. Otres versiones: [Español](Guia_espanol.md) ·
[English](Guia_english.md) · [Euskera](Guia_euskera.md).

---

## 1. ¿Qué ye esti programa?

Ye una **axenda telefónica de consola** del Conceyu de Cádiz. En cuenta d'abrir
decenes de páxines web, escribes una pallabra (`movilidad`, `deportes`, un nome…)
y amósate al instante: organismu, persona de referencia y cargu, teléfonu, corréu
electrónicu, direición, web, horariu y notes.

- Funciona **sin internet**: los datos van nel ficheru `datos_contactos.csv`.
- Hai **dos versiones ximeles**: Java pa Linux y .NET (C#) pa Windows, coles mesmes
  órdenes. Llee la sección del to sistema.
- ⚠️ Son datos **públicos y orientativos** (web oficial cadiz.es, consultada'l
  2026-12-10). Enantes d'un trámite oficial, confírmalos en
  [www.cadiz.es](https://www.cadiz.es). Nunca metas datos privaos nel CSV.

## 2. Requisitos

| | Linux (Java) | Windows (.NET) |
|---|---|---|
| Precises | Java 17 o posterior (`java -version`) | Windows 10/11. Cola `.exe` de la release, **nada más**. Pa compilar: .NET SDK 10 |
| Pa compilar | `javac` (incluyíu nel JDK) | `dotnet` na terminal |

¿Nun sabes si tienes Java? Abre una terminal y escribe `java -version`. Si sale
«command not found», instala'l paquete `default-jdk` (Ubuntu/Debian:
`sudo apt install default-jdk`) o usa'l `.jar` de la release con cualquier Java ≥17.

## 3. Instalación

### Opción A — release descargada (lo más cenciello)
1. Descarga'l ZIP de la release (`PaginasAmarillasAytoCadiz-v1.0.0.zip`).
2. Descomprímilo onde quieras (p. ex. `~/Documentos/paginas-amarillas-ayuntamiento-cadiz`).
3. **Importante:** dexa `datos_contactos.csv` xunto a los executables (ya vien asina).

### Opción B — dende'l códigue (GitHub/GitLab)
```bash
git clone https://github.com/BENDER35/paginas-amarillas-ayuntamiento-cadiz.git
cd paginas-amarillas-ayuntamiento-cadiz
bash scripts/compilar.sh        # crea dist/*.jar y la .exe de Windows
```

## 4. Usu en Linux (Java)

```bash
./paginas-amarillas-cadiz.sh                  # menú interactivu
./paginas-amarillas-cadiz.sh --listar         # ver les 30 fiques
./paginas-amarillas-cadiz.sh --buscar movilidad
./paginas-amarillas-cadiz.sh --persona "Bruno Gonzalez"
./paginas-amarillas-cadiz.sh --categoria Deportes
./paginas-amarillas-cadiz.sh --telefono 956
./paginas-amarillas-cadiz.sh --detalle 17     # Aguas de Cádiz
```
Sin llanzador: `javac -encoding UTF-8 -d java java/PaginasAmarillasCadiz.java` y
lluego `java -cp java PaginasAmarillasCadiz --buscar turismo`.
Col jar: `java -jar dist/PaginasAmarillasCadiz.jar --listar`.

## 5. Usu en Windows (.NET)

```bat
buscar-cadiz.cmd                              :: menú interactivu
buscar-cadiz.cmd --buscar movilidad
buscar-cadiz.ps1 --persona "Martin Vila"      :: dende PowerShell
PaginasAmarillasAytoCadiz.exe --listar        :: executable de la release
```
Dende'l códigue: abre una terminal en `dotnet\PaginasAmarillasAytoCadiz` y executa
`dotnet run -- --buscar deportes`.

## 6. Entender y editar los datos (datos_contactos.csv)

Cada llinia ye una fica; les columnes van separaes por `;` (puntu y coma):
```
id;nombre;tipo;categoria;persona_referencia;cargo;telefono;email;direccion;web;horario;notas;fuente
17;Aguas de Cádiz;Empresa municipal;Agua;Gerencia de Aguas de Cádiz;Empresa municipal de aguas;956 241 000…;…;Cádiz;https://www.aguasdecadiz.es;…;…;aguasdecadiz.es y cadiz.es
```
P'añadir un contautu: copia una llinia, cambia'l `id` por unu nuevu (30, 31…),
rellena los campos y guarda **en UTF-8**. Nun uses `;` dientro d'un campu; usa comes.
Al instante vas poder buscalu.

Trucu: la busca **ignora mayúscules y acentos**: `CADIZ` = `Cádiz` = `cadiz`.

## 7. Esportar resultaos

```bash
./paginas-amarillas-cadiz.sh --buscar Cadiz --exportar json resultados.json
./paginas-amarillas-cadiz.sh --categoria Cultura --exportar vcf cultura.vcf
buscar-cadiz.cmd --exportar csv todos.csv
```
Formatos: `txt` (fiques), `csv` (fueya de cálculu), `json` (pa otres apps) y `vcf`
(tarxetes que s'importen nel móvil/axenda). Si pones primero un filtru, espórtase
solo esi filtru.

## 8. Probar que funciona

```bash
./paginas-amarillas-cadiz.sh --probar     # prueba interna rápida
bash tests/probar.sh                      # batería completa Java + .NET
```
Tien que terminar en `RESULTADO: TODO CORRECTO ✔`. En Windows, la `.exe` tamién
trai `--probar` (verificáu executando'l binariu de Windows con Wine).

## 9. GitHub ⇄ GitLab: espeyu bidireccional automáticu

El proyeutu vive en dos sitios a la vez y **sincronícense solos**:
GitHub (`BENDER35/paginas-amarillas-ayuntamiento-cadiz`) y GitLab
(`BENDER_5000/paginas-amarillas-ayuntamiento-cadiz`).

- **Automáticu na nube:** un push a GitHub dispara `.github/workflows/mirror-a-gitlab.yml`
  (usa'l secretu `GITLAB_MIRROR_TOKEN`) y un push a GitLab dispara'l job
  `mirror-a-github` de `.gitlab-ci.yml` (usa la variable `GITHUB_TOKEN`).
  Dambos faen `git push --mirror`: copien cañes y etiquetes **sin crear commits**,
  por eso nun se formen bucles infinitos (l'otru llau yá tien esi mesmu commit).
  Amás, `.github/workflows/espejo-gitlab-a-github-programado.yml` execútase cada
  15 minutos y refléxase en GitHub lo que GitLab tenga de más (solo fast-forward;
  si hubiera diverxencia nun toca nada). Asina l'espeyu funciona mesmo si la
  cuota de runners de GitLab CI ta escosada.
- **Nel to ordenador:** `bash scripts/mirror_push.sh` (xubir a dambos) y
  `bash scripts/mirror_sync.sh` (bidireccional: si un llau va per delantre empuxa
  al otru; si dambos tienen commits nuevos, funde y xube'l resultáu).
- **Ponerlo en marcha nun clon nuevu:** añade los dos remotos y los secretos:
  ```bash
  git remote add origin https://github.com/BENDER35/paginas-amarillas-ayuntamiento-cadiz.git
  git remote add gitlab https://gitlab.com/BENDER_5000/paginas-amarillas-ayuntamiento-cadiz.git
  ```
  GitHub → Axustes → *Secrets and variables → Actions*: `GITLAB_MIRROR_TOKEN`
  (token de GitLab con permisu `api`/`write_repository`).
  GitLab → Axustes → *CI/CD → Variables*: `GITHUB_TOKEN` (PAT de GitHub con scope
  `repo`, enmascaráu). Si falta un secretu, l'espeyu s'omite con un avisu (la CI nun falla).
- **Verificar:** fai un commit nun llau, mira l'aición/pipeline del otru y compara
  el SHA (`git ls-remote https://github.com/…` vs `…gitlab.com/…`). Rexistru de la
  verificación d'esta release: `docs/MIRROR_VERIFICACION.md`.

## 10. Exercicios 🧪 (pa practicar)

1. Llista tou y cuenta cuántes empreses municipales hai (`--categoria "Empresa municipal"`).
2. Busca a la persona de referencia de Movilidá. ¿Qué cargu tien?
3. Busca `informacion` sin acentu. ¿Funciona? ¿Por qué?
4. Espórta les fiques de Cultura a VCF ya impórtales nel to móvil.
5. Añade un contautu inventáu de práticues (id 99), búscalu; llueu bórralu.
6. Fai un commit de prueba solo en GitLab y comprueba que llega a GitHub solu.
7. Executa `--buscar zzzznoexiste`: sale códigue 1. Úsalu nun `if` d'un script.

## 11. Solucionador de problemes 🔧

| Síntoma | Solución |
|---|---|
| `java: command not found` | Instala un JDK ≥17 (`sudo apt install default-jdk`) |
| `javac` nun esiste pero `java` sí | Falta-lte'l compilador del JDK: instala `default-jdk` o usa'l `.jar` |
| «nun s'atopó datos_contactos.csv» | Executa dende la carpeta del proyeutu o copia'l CSV xunto al programa; o `--csv ruta/al/ficheru.csv` |
| Los acentos salen raros (`Ã¡`) | Guarda'l CSV en **UTF-8** y abre la terminal con codificación UTF-8 |
| En Windows: «dotnet nun se reconoz» | Instala'l .NET SDK 10 dende https://dotnet.microsoft.com, o usa la `.exe` de la release |
| SmartScreen bloquia la `.exe` | «Más información → Executar de toes formes» (binariu sin firmar, normal en proyeutos llibres) |
| L'espeyu nun sincroniza | Revisa que tean los secretos `GITLAB_MIRROR_TOKEN` / `GITHUB_TOKEN` (§9) y prueba `scripts/mirror_sync.sh` |
| `--buscar` nun atopa nada | Prueba una pallabra más corta (p. ex. `turismo` en cuenta de `oficina municipal de turismo`); los acentos nun importen |

## 12. Glosariu rápidu

- **CSV**: ficheru de testu con columnes separaes por `;`. Equí vive l'axenda.
- **Jar**: executable Java portable (`.jar`); llánzase con `java -jar`.
- **Espeyu (mirror)**: copia automática d'un repositoriu n'otru sitiu.
- **Centralina**: teléfonu principal (956 241 000) que deriva a cada serviciu.
- **Persona de referencia**: cargu públicu responsable d'esi serviciu.
