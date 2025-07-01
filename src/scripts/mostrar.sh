#!/bin/bash

# Este script es un programa interactivo que no recibe argumentos.
# Debe preguntarle al usuario que etiqueta desea buscar y mostrar por
# pantalla todas las imágenes que tengan esa etiqueta, junto con su descripción.

# VErificar que el archivo de etiquetas exista.
if [[ ! -f "etiquetas.json" ]]; then
  echo "No existe el archivo: etiquetas.json."
  exit 1
fi

# Mostrar las etiquetas disponibles.
echo "Etiquetas disponibles:"
jq 'keys' "etiquetas.json"

# Preguntar y guardar la etiqeta buscada.
read -p "¿Que etiqueta desea buscar? " ETIQUETA

ETIQUETA=$(echo "$ETIQUETA" | tr '[:upper:]' '[:lower:]')

# Verificar que la etiqueta exista en el archivo etiquetas.json
if ! jq -e --arg e "$ETIQUETA" 'has($e)' "etiquetas.json" > /dev/null; then
  echo "No existe la etiqueta $ETIQUETA en etiquetas.json."
  exit 2
fi

# Obtener las imagenes con dicha etiqueta.
IMAGENES=$(jq -r --arg e "$ETIQUETA" '.[$e][]' "etiquetas.json")

# MOstrar las imagenes con jp2a.
for IMAGEN in $IMAGENES; do
  if [[ -f $IMAGEN ]]; then
    echo "MOstrando: $IMAGEN"
    jp2a --width=80 "$IMAGEN"
  else
    echo "No existe la imagen: $IMAGEN"
  fi
done
