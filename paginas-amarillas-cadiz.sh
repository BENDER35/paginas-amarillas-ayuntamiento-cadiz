#!/bin/bash
# Páginas Amarillas del Ayuntamiento de Cádiz — lanzador Linux (Java)
# Uso: ./paginas-amarillas-cadiz.sh [--buscar movilidad | --listar | --probar ...]
set -e
DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
export PAGINAS_CADIZ_CSV="${PAGINAS_CADIZ_CSV:-$DIR/datos_contactos.csv}"

JAR="$DIR/dist/PaginasAmarillasCadiz.jar"
if [ -f "$JAR" ]; then
  exec java -jar "$JAR" "$@"
fi

SRC="$DIR/java/PaginasAmarillasCadiz.java"
CLASSDIR="$DIR/java"
if [ ! -f "$CLASSDIR/PaginasAmarillasCadiz.class" ] || [ "$SRC" -nt "$CLASSDIR/PaginasAmarillasCadiz.class" ]; then
  echo "Compilando versión Java…" >&2
  javac -encoding UTF-8 -d "$CLASSDIR" "$SRC"
fi
exec java -cp "$CLASSDIR" PaginasAmarillasCadiz "$@"
