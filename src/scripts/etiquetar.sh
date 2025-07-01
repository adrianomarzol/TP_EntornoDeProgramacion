#!/bin/bash

# Este script trabaja sobre archivos de la carpeta actual que terminan en .jpg,
# clasificándolos usando YOLO y agregando una descripción de la imagen usando Moondream:
#
# Deben crear dos archivos JSON, etiquetas.json e imagenes.json (ver la estructura propuesta
# en ../../docs/aclaraciones.md).
# Usar el comando `jq` para manipular los archivos JSON.
# Asegúrese de devolver un valor de salida acorde a la situación.

# Crear los archivos de etiquetas y descripciones.
echo "{}" > etiquetas.json
echo "{}" > imagenes.json

# Recorrer las imágenes del directorio de imagenes.
for IMAGEN in *.jpg; do
  echo "Etiquetando imagen: $IMAGEN"

  # Obtener las etiquetas utilizando yolo.
  ETIQUETAS=$(yolo predict source="$IMAGEN" 2>/dev/null | \
  grep -Eo 'image 1/1 .* [0-9]+ [a-zA-Z]+' | grep -Eo '[0-9]+ [a-zA-Z]+' | grep -Eo '[a-zA-Z]+' | tr '\n' ' ') 

  # Si yolo no detecta etiquetas poner etiqueta no_detections.
  if [[ -z $ETIQUETAS ]]; then
    ETIQUETAS="no_detections"
  fi

  # Recorrer las etiquetas de cada imagen.
  for ETIQUETA in $ETIQUETAS; do
    # Verificar si la etiqueta ya existe.
    if jq -e --arg e "$ETIQUETA" '.[$e]' "etiquetas.json" 2>/dev/null; then
      # Agregar la imagen si no está.
      if ! jq --arg e "$ETIQUETA" --arg IMAGEN "$IMAGEN" '.[$e][] | select(. == $IMAGEN)' "etiquetas.json" | \
      grep -q .; then
        jq --arg e "$ETIQUETA" --arg IMAGEN "$IMAGEN" '.[$e] += [$IMAGEN]' "etiquetas.json" > tmp && \
        mv tmp "etiquetas.json"
      fi
    else
      # Sino crear la nueva clave con la imagen.
      jq --arg e "$ETIQUETA" --arg IMAGEN "$IMAGEN" '. + {($e): [$IMAGEN]}' "etiquetas.json" > tmp && \
      mv tmp "etiquetas.json"
    fi
  done
  echo "Describiendo la imagen: $IMAGEN"

  # Obtener la descripción de cada imagen utilizando ollama moondream.
  DESCRIPCION=$(ollama run moondream "{'content': 'Describe me this image', 'images': '$IMAGEN'}" | \
  sed 's/"/\\"/g' | tr "\n" "")

  # Agregar las imágenes con su descripción a imagenes.json.
  jq --arg IMAGEN "$IMAGEN" --arg DESCRIPCION "$DESCRIPCION" '. + {($IMAGEN): $DESCRIPCION}' "imagenes.json" > \
  tmp && mv tmp "imagenes.json"
done

echo "Etiquetas guardadas en: etiquetas.json"
echo "Descripciones guardadas en: imagenes.json"
