#!/bin/bash

# Este script debe descargar una sola imagen desde internet en la carpeta actual.
# Puede recibir un argumento opcional indicando la clase de la imagen.
# El nombre del archivo deberá ser único, una opción para evitar repetición de imágenes
# y asegurar que sea único se puede usar su suma de verificación.
# Las imágenes descargadas tienen extensión .jpg.
# Asegúrese de devolver un valor de salida acorde a la situación.

# Guardar URL para descargar las imagenes.
SEED=$RANDOM
URL="https://image.pollinations.ai/prompt/a%20photo%20of%20a%20$1?seed=$SEED"

# Nombre provisiorio de la imagen descargada.
NOMBRE_PROV="imagen_$(date +%Y%m%d_%H%M%S).jpg"

# Descargar la imagen.
wget -q -O "$NOMBRE_PROV" "$URL"

echo "Descargando imagen..."

# Verificar descarga.
if [[ $? -eq 0 ]]; then
  echo "Imagen descargada exitosamente."
  
  # Modificar nombre a suma de verificación de la imagen.
  SUMA=$(sha256sum "$NOMBRE_PROV" | awk '{print $1}')
  NOMBRE_DEF="$SUMA.jpg"

  # Guardar la imagen con la suma de verificación como nombre.
  mv "$NOMBRE_PROV" "$NOMBRE_DEF"
  echo "Guardada en: $NOMBRE_DEF"
  exit 0
else
  echo "Error: No se pudo descargar la imagen."
  exit 1
fi
