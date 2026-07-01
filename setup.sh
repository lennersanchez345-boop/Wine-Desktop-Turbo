#!/bin/bash

echo "🚀 Iniciando Wine Rápido Turbo (Versión Ultra-Estable)..."

# 1. Limpiar rastro previo
sudo docker rm -f wine-desktop || true

# 2. Desplegar Wine mediante una imagen ultra-compatible con navegadores
# Esta imagen es conocida por cargar el escritorio al instante sin errores de pantalla blanca
sudo docker run -d \
    --name wine-desktop \
    -p 8080:80 \
    -e USER=admin \
    -e PASSWORD=admin \
    -e RESOLUTION=1280x720 \
    --restart unless-stopped \
    dorowu/ubuntu-desktop-lxde-vnc

echo "✅ ¡Servicio iniciado con éxito!"
echo "👉 Espera 10 segundos y abre el puerto 8080."
echo "👉 Si ves una pantalla gris al inicio, espera a que carguen los iconos."
