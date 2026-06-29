#!/bin/bash

echo "Iniciando automatización ultra-rápida..."

# 1. Instalar Tailscale de forma silenciosa y rápida
if ! command -v tailscale &> /dev/null; then
    curl -fsSL https://tailscale.com/install.sh | sh > /dev/null 2>&1
fi

# 2. Iniciar Tailscale en segundo plano si la clave está presente
if [ -n "$TAILSCALE_AUTHKEY" ]; then
    sudo tailscale up --authkey=$TAILSCALE_AUTHKEY --hostname codespace-rdp --accept-routes > /dev/null 2>&1 &
fi

# 3. Descargar e iniciar Windows 11 inmediatamente
# Usamos docker run directamente para evitar la sobrecarga de docker-compose y asegurar que empiece YA
docker run -d \
    --name windows \
    --device=/dev/kvm \
    --device=/dev/net/tun \
    --cap-add NET_ADMIN \
    -p 8006:8006 \
    -p 3389:3389/tcp \
    -p 3389:3389/udp \
    -e VERSION="11" \
    -e RAM_SIZE="8G" \
    -e CPU_CORES="4" \
    -e USERNAME="admin" \
    -e PASSWORD="admin@123" \
    --stop-timeout 120 \
    dockurr/windows

echo "¡Todo listo! Windows 11 se está descargando e iniciando en segundo plano."
echo "Puedes ver el progreso en el puerto 8006 (VNC Web Viewer)."
