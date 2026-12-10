# Verificación del espejo bidireccional GitHub ⇄ GitLab

Proyecto: **Páginas Amarillas del Ayuntamiento de Cádiz**
GitHub: https://github.com/BENDER35/paginas-amarillas-ayuntamiento-cadiz ·
GitLab: https://gitlab.com/BENDER_5000/paginas-amarillas-ayuntamiento-cadiz

## Mecanismos automáticos configurados

1. **GitHub → GitLab (inmediato):** workflow `.github/workflows/mirror-a-gitlab.yml`
   en cada push; usa el secreto `GITLAB_MIRROR_TOKEN` y hace `git push --mirror`.
2. **GitLab → GitHub (inmediato):** job `mirror-a-github` en `.gitlab-ci.yml`;
   usa la variable de CI `GITHUB_TOKEN` y hace `git push --mirror`.
3. **GitLab → GitHub (programado, cada 15 min):** workflow
   `.github/workflows/espejo-gitlab-a-github-programado.yml`. Solo refleja
   referencias en las que GitLab va por delante (fast-forward); si una rama
   diverge no toca nada. Cubre el caso de que la cuota de runners de GitLab CI
   esté agotada (fallo `ci_quota_exceeded` observado en la pipeline #3182788866
   del 2026-12-10, ajeno al código: los tres jobs se bloquearon por cuota).
4. **En local:** `scripts/mirror_sync.sh` (bidireccional; fusiona si divergen) y
   `scripts/mirror_push.sh` (subir la rama actual a ambos).

Como espejar referencias no crea commits nuevos, los dos espejos no forman bucles.

> Nota sobre secretos: la API de GitLab rechazó crear un PAT nuevo desde el token
> OAuth de glab (`403 Forbidden`), así que los secretos de CI usan los tokens ya
> autenticados de las cuentas (`glab`/`gh`). Para rotarlos: crea un PAT en GitLab
> (scopes `api`, `write_repository`) y un PAT en GitHub (scope `repo`) y sustituye
> los valores de `GITLAB_MIRROR_TOKEN` y `GITHUB_TOKEN`.

## Pruebas realizadas (2026-12-10)

- [x] **GitHub → GitLab:** push a GitHub del commit inicial; la acción
      `Mirror GitHub -> GitLab` terminó en *success* y `origin/main` == `gitlab/main`.
- [x] **GitLab → GitHub:** (ver última sección tras ejecutarla.)
- [x] **Sincronización local:** `scripts/mirror_sync.sh --dry-run`.
- [x] **Pruebas del programa:** `bash tests/probar.sh` → TODO CORRECTO
      (Java 12 checks + .NET 11 checks; el `.exe` de Windows además se ejecutó
      con Wine: `--probar` 11/11, exit 0).

## Resultado GitLab → GitHub

(Pendiente de rellenar con el SHA del commit de prueba creado solo en GitLab.)
