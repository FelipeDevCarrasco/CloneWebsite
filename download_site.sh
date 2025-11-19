#!/bin/bash
# Script para descargar el contenido completo de www.sandos.cl

URL="https://www.sandos.cl"
OUTPUT_DIR="sandos_cl"

# Crear directorio de salida
mkdir -p "$OUTPUT_DIR"

echo "Descargando $URL..."
echo "El contenido se guardará en: $(pwd)/$OUTPUT_DIR"
echo ""
echo "Iniciando descarga..."
echo ""

# Descargar sitio completo con wget
wget \
  --mirror \
  --convert-links \
  --adjust-extension \
  --page-requisites \
  --no-parent \
  --no-host-directories \
  --cut-dirs=0 \
  --user-agent="Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36" \
  --wait=1 \
  --random-wait \
  --limit-rate=200k \
  --recursive \
  --level=5 \
  --domains=sandos.cl \
  --no-clobber \
  --timestamping \
  --directory-prefix="$OUTPUT_DIR" \
  "$URL"

if [ $? -eq 0 ]; then
  echo ""
  echo "✓ Descarga completada en: $(pwd)/$OUTPUT_DIR"
else
  echo ""
  echo "✗ Error durante la descarga"
  exit 1
fi

