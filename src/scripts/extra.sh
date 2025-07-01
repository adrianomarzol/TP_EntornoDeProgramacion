#! /bin/bash

# Este script cuenta la cantidad de imagenes que hay en el directorio y la cantidad
# de etiquetas diferentes detectadas. Muestra el numero de imagenes y etiquetas
# por pantalla.

# Verificar que existan los archivos de etiquetas e imagenes.
if [[ ! -f "etiquetas.json" ]]; then
  echo "No existe el archivo de etiquetas.json"
  exit 1
fi
if [[ ! -f "imagenes.json" ]]; then
  echo "No existe el archivo de imagenes.json"
fi
# Contar la cantidad de imagenes.
CANTIDAD_IMAGENES=$(jq 'keys | length' "imagenes.json")

# Contar la cantidad de etiquetas individuales.
CANTIDAD_ETIQUETAS=$(jq 'keys | length' "etiquetas.json")

echo "Informacion de carpeta imagenes:"
echo "Cantidad de imagenes en el directorio: $CANTIDAD_IMAGENES."
echo "Cantidad de etiquetas unicas etiquetas.json: $CANTIDAD_ETIQUETAS."

