#!/bin/bash

echo "🚀 Iniciando configuración PLUG-AND-PLAY optimizada..."

# 1. Instalación y arranque robusto de Tailscale
if ! command -v tailscale &> /dev/null; then
    echo "📦 Instalando Tailscale..."
    curl -fsSL https://tailscale.com/install.sh | sh > /dev/null 2>&1
fi

if [ -n "$TAILSCALE_AUTHKEY" ]; then
    echo "🔑 Conectando a la red privada Tailscale..."
    # Usamos --accept-dns=false para evitar conflictos de resolución en Codespaces
    sudo tailscale up --authkey=$TAILSCALE_AUTHKEY --hostname codespace-rdp --accept-routes --accept-dns=false > /dev/null 2>&1 &
fi

# 2. Despliegue de Windows 11 con parámetros de acceso directo
echo "💿 Desplegando Windows 11 (Acceso Directo Activado)..."

# Limpiar instancia previa para asegurar cambios
sudo docker rm -f windows || true

# Ejecución con parámetros críticos para estabilidad:
# - NO_VNC_AUTH: Elimina el error 401 en el navegador
# - RDP_PORT: Asegura el puerto estándar
# - KEYBOARD: Configurado en español por defecto
# - RAM/CPU: Ajustados para fluidez en Android/Web
sudo docker run -d \
    --name windows \
    --device=/dev/kvm \
    --device=/dev/net/tun \
    --cap-add NET_ADMIN \
    -p 8006:8006 \
    -p 3389:3389/tcp \
    -p 3389:3389/udp \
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

echo "✅ ¡Configuración completada!"
echo "👉 Acceso Web: Usa el puerto 8006 (Sin contraseña de visor)"
echo "👉 Acceso RDP: Usa la IP de Tailscale o 'codespace-rdp' (Puerto 3389)"
