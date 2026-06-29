#!/bin/bash

echo "🚀 Iniciando configuración robusta..."

# 1. Instalar Tailscale manualmente (evita fallos en devcontainer features)
if ! command -v tailscale &> /dev/null; then
    echo "📦 Instalando Tailscale..."
    curl -fsSL https://tailscale.com/install.sh | sh > /dev/null 2>&1
fi

# 2. Iniciar Tailscale si la clave existe
if [ -n "$TAILSCALE_AUTHKEY" ]; then
    echo "🔑 Autenticando Tailscale..."
    sudo tailscale up --authkey=$TAILSCALE_AUTHKEY --hostname codespace-rdp --accept-routes > /dev/null 2>&1 &
fi

# 3. Descargar e iniciar Windows 11
echo "💿 Desplegando Windows 11..."
# Limpiar si existe
sudo docker rm -f windows || true

# Ejecutar
sudo docker run -d \
    --name windows \
    --device=/dev/kvm \
    --device=/dev/net/tun \
    --cap-add NET_ADMIN \
    -p 8006:8006 \
    -p 3389:3389/tcp \
    -p 3389:3389/udp \
    -e VERSION="11" \
    -e RAM_SIZE="4G" \
    -e CPU_CORES="2" \
    -e USERNAME="admin" \
    -e PASSWORD="admin@123" \
    -v windows_data:/storage \
    --stop-timeout 120 \
    dockurr/windows

echo "✅ ¡Configuración completada con éxito!"
