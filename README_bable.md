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

---

## Avisu llegal

- **Carácter non oficial:** Esti proyeutu ye una iniciativa ciudadana ya informativa, ensin vinculación cola alministración, organismu o empresa de la que se recueyen los datos. Nun ye un canal oficial d'atención nin de tramitación.
- **Veracidá y actualización:** Los datos vienen de fontes públiques y oficiales cuando asina s'indica, pero pueden contener fallos o quedar desactualizaos ensin preavisu. Verifica siempre la información na fonte oficial enantes de cualquier usu oficial o relevante.
- **Datos personales:** Solo s'inclúin datos de contautu públicos (cargos, teléfonos de centralina/servicios y webs institucionales). Si yes una persona afeutada y quies solicitar la correición, actualización o eliminación de los tos datos, abre un *issue* nesti repositoriu o contauta cola persona titular del proyeutu. El tratamientu realízase conforme al Reglamentu (UE) 2016/679 (RGPD) y la Llei Orgánica 3/2018 (LOPDGDD).
- **Propiedá intelectual y reutilización:** El códigu distribúise baxo la llicencia indicada en `LICENSE`, si esiste. Los datos y conteníos de terceros pertenecen a los sos correspondientes titulares y tienen que reutilizase respetando les condiciones publicaes por cada fonte (por exemplu, términos d'*open data* o llicencia ODbL cuando proceda).
- **Responsabilidá:** La persona autora nun responde del usu que se faiga de la información nin de los daños derivaos de decisiones tomaes basándose nella, nin de los conteníos de los sitios enllazaos. L'usu d'esti proyeutu implica aceptar esti avisu.
- **Emerxencies y unviu de currículums:** Nun uses los teléfonos, correos electrónicos nin direiciones d'esti direutoriu pa casos d'emerxencia nin pa unviar el tos currículum al departamentu de recursos humanos de nengún organismu nin empresa. Nuna emerxencia llama al 112 o contauta direutamente col serviciu oficial correspondiente, y pa unviar el tos currículum usa namái los canales oficiales d'emplegu de cada organismu o empresa. Esti proyeutu ye namái un direutoriu informativu y nun ye un canal oficial d'atención, tramitación nin selección de personal.

<!-- email-linkedin-v1.1.0 -->
## Busca por corréu electrónicu y LinkedIn (v1.1.0, 2026-12-13)

Toles les bases de datos d'esta serie acepten busca por corréu electrónicu y por cuenta de LinkedIn. Ferramienta común ensin dependencies:

```bash
python3 buscar_contactos.py --email testu
python3 buscar_contactos.py --linkedin empresa
python3 buscar_contactos.py --con-email
python3 buscar_contactos.py --con-linkedin
```

La columna `email_verificacion` amuesa l'estáu de cada corréu (`ok_mx`, `sintaxis_ok_sin_mx`, `sintaxis_invalida`, `sin_correo_publicado`) y la columna `linkedin` contién la páxina corporativa verificada cuando esiste. Detalle por repositoriu: `VERIFICACION_EMAIL_LINKEDIN_2026-12-13.md`.
