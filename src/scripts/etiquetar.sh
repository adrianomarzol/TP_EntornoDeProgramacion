#!/bin/bash

# Este script trabaja sobre archivos de la carpeta actual que terminan en .jpg,
# clasificándolos usando YOLO y agregando una descripción de la imagen usando Moondream:
#
# Deben crear dos archivos JSON, etiquetas.json e imagenes.json (ver la estructura propuesta
# en ../../docs/aclaraciones.md).
# Usar el comando `jq` para manipular los archivos JSON.
# Asegúrese de devolver un valor de salida acorde a la situación.

echo "{}" > etiquetas.json

for IMAGEN in *.jpg; do
  echo "Etiquetando imagen: $IMAGEN"

  ETIQUETAS=$(yolo predict source="$IMAGEN" 2>/dev/null | \
  grep -Eo 'image 1/1 .* [0-9]+ [a-zA-Z]+' | grep -Eo '[0-9]+ [a-zA-Z]+' | grep -Eo '[a-zA-Z]+' | tr '\n' ' ') 
  echo "$ETIQUETAS"
done
