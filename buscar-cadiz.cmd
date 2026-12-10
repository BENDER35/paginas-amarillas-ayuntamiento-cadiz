@echo off
rem Paginas Amarillas del Ayuntamiento de Cadiz - lanzador Windows (.NET)
setlocal
set "DIR=%~dp0"
set "PAGINAS_CADIZ_CSV=%DIR%datos_contactos.csv"
if exist "%DIR%dist\PaginasAmarillasAytoCadiz.exe" (
  "%DIR%dist\PaginasAmarillasAytoCadiz.exe" %*
  exit /b %ERRORLEVEL%
)
if exist "%DIR%dotnet\PaginasAmarillasAytoCadiz\PaginasAmarillasAytoCadiz.csproj" (
  dotnet run --project "%DIR%dotnet\PaginasAmarillasAytoCadiz\PaginasAmarillasAytoCadiz.csproj" -- %*
  exit /b %ERRORLEVEL%
)
echo No se encontro el ejecutable ni el proyecto .NET. Revisa la Guia_espanol.md
exit /b 2
