# Windows — Páginas Amarillas del Ayuntamiento de Cádiz

Versión Windows de este repo.

- Proyecto .NET (Windows): `dotnet/PaginasAmarillasAytoCadiz/PaginasAmarillasAytoCadiz.csproj`
- Lanzador/es en raíz: `buscar-cadiz.cmd`, `buscar-cadiz.ps1`

Uso:

```powershell
 powershell -ExecutionPolicy Bypass -File windows\paginas-amarillas-ayuntamiento-cadiz.ps1 --list
 windows\paginas-amarillas-ayuntamiento-cadiz.cmd
```

El lanzador detecta .exe publicado, proyecto .NET, lanzador PowerShell/CMD de la raíz, Python, Java o shell vía WSL (ver PLATAFORMAS.md).
