# Cádizko Udalaren Orri Horiak

Kontsolako bilatzailea Cádizko Udalaren **harremanetarako datuak eta erreferentziako
pertsonak** aurkitzeko: sailak, udal-enpresak (Aguas de Cádiz, Onda Cádiz, Eléctrica
de Cádiz, PROCASA, Cádiz 2000…), autonomia-erakundeak (IMD, IFEF, Fundación de la
Mujer), zerbitzu funtsezkoak eta udal-bulegoak.

> ⚠️ **Egiaztatu datuak beti webgune ofizialean** ([cadiz.es](https://www.cadiz.es) /
> [transparencia.cadiz.es](https://transparencia.cadiz.es)) erabilera ofizialaren aurretik.
> Erregistro bakoitzak `fuente` (iturria) zutabea darama. Ez dago datu pribaturik:
> kargu publikoak, zentralitako/zerbitzuetako telefonoak eta erakunde-webguneak soilik.

🌐 Hizkuntzak: [Gaztelania](README.md) · [English](README_english.md) · [Euskera](README_euskera.md) · [Bable/asturianu](README_bable.md)
📖 Gida didaktikoa: [Gaztelania](Guia_espanol.md) · [English](Guia_english.md) · [Euskera](Guia_euskera.md) · [Bable](Guia_bable.md)

## Bi bertsio, datu-multzo bakarra

| Plataforma | Teknologia | Karpeta | Releaseko exekutagarria |
|---|---|---|---|
| **Linux** | Java 17+ (OpenJDK 25-rekin probatua) | `java/` | `PaginasAmarillasCadiz.jar` |
| **Windows** | C# / .NET 10 | `dotnet/PaginasAmarillasAytoCadiz/` | `PaginasAmarillasAytoCadiz.exe` (win-x64) |

Biek **fichero berbera** irakurtzen dute: `datos_contactos.csv` (puntu eta koma,
UTF-8), beraz datu bat behin zuzentzen duzunean bi programek ikusiko dute.

## Erabilera azkarra

**Linux (Java)**
```bash
./paginas-amarillas-cadiz.sh                  # menu interaktiboa
./paginas-amarillas-cadiz.sh --listar
./paginas-amarillas-cadiz.sh --buscar movilidad
```

**Windows (.NET)**
```bat
buscar-cadiz.cmd                               :: menu interaktiboa
buscar-cadiz.cmd --buscar movilidad
PaginasAmarillasAytoCadiz.exe --persona "Bruno Gonzalez"
```

**Azentuak aukerakoak dira**: `cadiz`, `policia`, `informacion` hitzek Cádiz,
Policía eta información aurkitzen dituzte (bilaketa azentu eta maiuskulagabea da).

## Aukerak (berdinak Java eta .NET-en)

```
(aukerarik gabe)        Menu interaktiboa
--listar | -l           Kontaktua guztiak erakutsi
--buscar <testua> | -b  Eremu guztietan bilatu
--categoria <testua>    Kategoria/motaren arabera iragazi (Deportes, Cultura…)
--persona <testua>      Erreferentziako pertsona edo karguaren arabera bilatu
--telefono <testua>     Telefonoren arabera bilatu (ad.: 956)
--detalle <id>          Erregistro bat bere zenbakiarekin erakutsi
--exportar <fmt> <bidea> Emaitza esportatu: txt | csv | json | vcf (kontaktu-txartelak)
--csv <bidea>           Beste datu-fitxategi bat erabili
--probar | --test       Barne-proba automatikoa (PASS/FAIL)
--version | -v          Bertsioa
--ayuda | -h            Laguntza
```

Irteera-kodeak: `0` ✅ aurkitua · `1` 🔍 emaitzarik ez · `2` ❌ erabilera-errorea.
Scriptetarako aproposa: `programa --buscar turismo || echo "ez dago"`.

## Kode-ituritik konpilatzea

```bash
bash scripts/compilar.sh     # dist/PaginasAmarillasCadiz.jar eta win-x64 .exe sortzen ditu
bash tests/probar.sh         # proba-sorta osoa (Java + .NET)
```

## Egitura

```
datos_contactos.csv                  Datuak (iturri editagarri bakarra)
java/PaginasAmarillasCadiz.java      Linux bertsioa (fitxategi bakarra, mendekotasunik gabe)
dotnet/PaginasAmarillasAytoCadiz/    Windows bertsioa (C# .NET 10 kontsola)
paginas-amarillas-cadiz.sh           Linux abiarazlea
buscar-cadiz.cmd / .ps1              Windows abiarazleak
scripts/compilar.sh                  Bi bertsioen konpilazioa
scripts/mirror_push.sh / mirror_sync.sh  GitHub ⇄ GitLab ispilu-laguntzaileak
tests/probar.sh                      Proba automatikoak
.github/workflows/mirror-a-gitlab.yml, .gitlab-ci.yml   CI ispilu automatikoa
```

## GitHub ⇄ GitLab ispilu bidirekzionala

- 🌐 GitHub: https://github.com/BENDER35/paginas-amarillas-ayuntamiento-cadiz
- 🦊 GitLab: https://gitlab.com/BENDER_5000/paginas-amarillas-ayuntamiento-cadiz
- Alde bateko bultzada bakoitza bestera islatzen da `git push --mirror` erabiliz
  (GitHub Actions + GitLab CI). Erreferentziak islatzeak **ez du commit berririk
  sortzen**, beraz ez dago amaierarik gabeko begiztarik.
- Tokian tokiko: `scripts/mirror_sync.sh` bi noranzkoetan sinkronizatzen du
  (desbideratuta badaude, fusionatzen du).
- Sekretuak, konfigurazioa eta egiaztapena: ikusi `Guia_euskera.md` §9 eta
  `docs/MIRROR_VERIFICACION.md`.

## Kontaktua gehitu edo zuzentzea

Editatu `datos_contactos.csv` testu-editore batekin (`;` bereizitako zutabeak):
`id;nombre;tipo;categoria;persona_referencia;cargo;telefono;email;direccion;web;horario;notas;fuente`
Gorde UTF-8-n — bi programek berehala ikusiko dute. Ikusi gida §6.

## Lizentzia

MIT — ikusi `LICENSE`. Herritarrei laguntzeko proiektua; ez da Cádizko Udalaren
produktua ofizialik.

---

## Lege-oharra

- **Izaki ez-ofiziala:** Proiektu hau herritarren ekimen informatiboa da, eta ez du loturarik datuak biltzen diren administrazio, erakunde edo enpresarekin. Ez da arreta edo tramiteetarako bide ofizial bat.
- **Egiazintasuna eta eguneratzea:** Datuak iturri publiko eta ofizialetatik datoz, hala adierazita dagoenean, baina akatsak izan ditzakete edo eguneratu gabe gelditu daitezke aurretiko abisurik gabe. Egiaztatu informazioa beti iturri ofizialean, erabilera ofizial edo garrantzitsuren aurretik.
- **Datu pertsonalak:** Harremanetarako datu publikoak bakarrik sartzen dira (kargu publikoak, zentralitako eta zerbitzuetako telefonoak, eta erakunde-webguneak). Kaltetutako pertsona bazara eta zure datuen zuzenketa, eguneratzea edo ezabatzea eskatu nahi baduzu, ireki *issue* bat biltegi honetan edo jarri harremanetan proiektuaren titularrarekin. Tratamendua (EB) 2016/679 Erregelamenduaren (DBEO/GDPR) eta 3/2018 Lege Organikoaren (LOPDGDD) arabera egiten da.
- **Jabetza intelektuala eta berrerabilpena:** Kodea `LICENSE` fitxategian adierazitako lizentziaren babesean banatzen da, halakorik badago. Hirugarrenen datuak eta edukiak dagozkien titularrenak dira, eta iturri bakoitzak argitaratutako baldintzak errespetatuz berrerabili behar dira (adibidez, open data baldintzak edo ODbL lizentzia, hala dagokionean).
- **Erantzukizuna:** Egilea ez da informazioaren erabileraz, horretan oinarritutako erabakietatik sortutako kalteez, ezta estekatutako guneetako edukiez ere erantzule egiten. Proiektu hau erabiltzeak lege-oharra onartzea dakar.
- **Larrialdiak eta curriculumak bidaltzea:** Ez erabili direktorio honetako telefonoak, helbide elektronikoak ezta helbideak ere larrialdietarako edo erakunderen edo enpresaren giza baliabideen sailera zure curriculuma bidaltzeko. Larrialdi-kasu batean deitu 112 zenbakira edo jarri harremanetan zuzenean dagokion zerbitzu ofizialarekin, eta zure curriculuma bidaltzeko erabili erakunde edo enpresa bakoitzaren lan-kanal ofizialak bakarrik. Proiektu hau informazio-direktorio bat baino ez da, eta ez da arreta, izapide edo langileen hautaketarako bide ofizial bat.

<!-- email-linkedin-v1.1.0 -->
## Posta elektronikoaren eta LinkedInen bidezko bilaketa (v1.1.0, 2026-12-13)

Serie honetako datu-base guztiek posta elektronikoaren eta LinkedIn kontuaren bidezko bilaketa onartzen dute. Mendekotasunik gabeko tresna komun:

```bash
python3 buscar_contactos.py --email testua
python3 buscar_contactos.py --linkedin enpresa
python3 buscar_contactos.py --con-email
python3 buscar_contactos.py --con-linkedin
```

`email_verificacion` zutabeak posta bakoitzaren egoera erakusten du (`ok_mx`, `sintaxis_ok_sin_mx`, `sintaxis_invalida`, `sin_correo_publicado`) eta `linkedin` zutabeak egiaztatutako enpresa orria dauka existitzen bada. Xehetasunak: `VERIFICACION_EMAIL_LINKEDIN_2026-12-13.md`.
