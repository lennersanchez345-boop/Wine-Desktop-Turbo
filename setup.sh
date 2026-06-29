#!/bin/bash

echo "🚀 Iniciando Windows 11 - Modo Navegador (Ultra-Rápido)..."

# 1. Limpiar cualquier rastro previo
sudo docker rm -f windows || true

# 2. Desplegar Windows 11 optimizado para el navegador
# Parámetros clave:
# - NO_VNC_AUTH: Acceso directo sin login en el visor
# - RAM/CPU: Máxima potencia asignada
# - VIEWPORT: Ajustado para pantallas estándar de navegador
sudo docker run -d \
    --name windows \
    --device=/dev/kvm \
    --device=/dev/net/tun \
    --cap-add NET_ADMIN \
    -p 8006:8006 \
    -e VERSION="11" \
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

echo "✅ ¡Todo listo!"
echo "👉 El escritorio de Windows se abrirá automáticamente en tu navegador."
echo "👉 Si no se abre solo, ve a la pestaña 'Ports' y abre el puerto 8006."
