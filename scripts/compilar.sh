#!/bin/bash
# Compila la versión Java (jar) y, si hay SDK .NET, la versión .NET para Windows (win-x64).
set -e
DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$DIR"
mkdir -p dist

echo "== Java (Linux) =="
javac -encoding UTF-8 -d java java/PaginasAmarillasCadiz.java
printf 'Main-Class: PaginasAmarillasCadiz\n' > /tmp/paginas-manifest.txt
jar cfm dist/PaginasAmarillasCadiz.jar /tmp/paginas-manifest.txt -C java PaginasAmarillasCadiz.class \
  $(for f in java/PaginasAmarillasCadiz\$*.class; do [ -e "$f" ] && echo "-C java $(basename "$f")"; done)
cp -n datos_contactos.csv dist/ 2>/dev/null || cp datos_contactos.csv dist/
echo "OK dist/PaginasAmarillasCadiz.jar"

if command -v dotnet >/dev/null 2>&1; then
  echo "== .NET (Windows win-x64, requiere descargar el runtime pack la primera vez) =="
  dotnet publish dotnet/PaginasAmarillasAytoCadiz/PaginasAmarillasAytoCadiz.csproj \
    -c Release -r win-x64 --self-contained false -p:PublishSingleFile=true -o dist/win-x64 || {
      echo "AVISO: no se pudo publicar win-x64; se publica para la plataforma actual."
      dotnet publish dotnet/PaginasAmarillasAytoCadiz/PaginasAmarillasAytoCadiz.csproj -c Release -o dist/dotnet
    }
  cp -n datos_contactos.csv dist/ 2>/dev/null || true
  echo "OK .NET publicado en dist/"
else
  echo "AVISO: dotnet no encontrado; se omite la versión Windows."
fi
