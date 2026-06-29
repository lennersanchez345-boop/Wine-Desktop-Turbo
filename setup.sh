#!/bin/bash

echo "🚀 Iniciando Windows 10 LTSC - Máxima Estabilidad (Trading & Dev)..."

# 1. Limpiar rastro previo y volumen de datos para asegurar Clean Rebuild de Windows
sudo docker rm -f windows || true
sudo docker volume rm windows_data || true

# 2. Desplegar Windows 10 LTSC optimizado
# Parámetros clave:
# - VERSION: "ltsc" para la versión más ligera y estable.
# - RAM/CPU: 6GB / 4 Cores para máximo rendimiento.
# - NO_VNC_AUTH: Acceso directo vía navegador.
sudo docker run -d \
    --name windows \
    --device=/dev/kvm \
    --device=/dev/net/tun \
    --cap-add NET_ADMIN \
    -p 8006:8006 \
    -e VERSION="ltsc" \
    -e RAM_SIZE="6G" \
    -e CPU_CORES="4" \
    -e USERNAME="admin" \
    -e PASSWORD="admin@123" \
    -e KEYBOARD="es" \
    -e VIEWPORT="1280x720" \
    -v windows_data:/storage \
    --stop-timeout 120 \
    --restart unless-stopped \
    dockurr/windows

echo "✅ ¡Cambio a Windows 10 LTSC completado!"
echo "👉 El sistema se está instalando de forma limpia. Espera un momento y abre el puerto 8006."
