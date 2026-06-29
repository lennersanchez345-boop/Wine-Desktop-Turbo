#!/bin/bash

# Función de validación
validate_secrets() {
    echo "🔍 Validando configuración..."
    if [ -z "$TAILSCALE_AUTHKEY" ]; then
        echo "❌ ERROR: TAILSCALE_AUTHKEY no está configurado en los secretos de Codespaces."
        echo "⚠️ Por favor, ve a Settings > Secrets and variables > Codespaces y añade TAILSCALE_AUTHKEY."
        exit 1
    else
        echo "✅ TAILSCALE_AUTHKEY detectado."
    fi
}

# Función de ejecución principal
run_rdp() {
    echo "🚀 Iniciando Windows 11 RDP..."
    
    # Iniciar el contenedor de Windows 11
    # VERSION=11: Versión de Windows
    # RAM_SIZE=8G: Memoria RAM
    # CPU_CORES=4: Núcleos de CPU
    # DHCP=Y: Para mejor integración de red si es posible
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
        -e MANUAL="N" \
        --stop-timeout 120 \
        dockurr/windows

    echo "✅ Contenedor iniciado. Todo el proceso es automático."
    echo "📺 Puedes monitorear la instalación en el puerto 8006 (VNC)."
}

# Lógica de argumentos
case "$1" in
    --validate)
        validate_secrets
        ;;
    --run)
        run_rdp
        ;;
    *)
        validate_secrets
        run_rdp
        ;;
esac
