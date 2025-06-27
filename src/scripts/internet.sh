#!/bin/bash

# Este script simplemente debe chequear que haya conexión a internet.
# Asegúrese de retornar un valor de salida acorde a la situación.
# Puede que necesite modificar el archivo Dockerfile.

echo "Comprobando la conexión a internet..."

# Comprobar la conexión a internet con ping.
ping -c 5 -W 5 google.com > /dev/null 2>&1

# Verificar que el comando anterior sea exitoso.
if [[ $? -eq 0 ]]; then
  echo "Conexión detectada."
  exit 0
else
  echo "Error: No hay conexión a internet."
  exit 1
fi
