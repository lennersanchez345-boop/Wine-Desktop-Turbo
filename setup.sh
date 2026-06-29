#!/bin/bash

# Función de ejecución principal
run_rdp() {
    echo "🚀 Iniciando despliegue de Windows 11..."
    
    # Asegurar que docker esté listo
    sleep 5
    
    # Limpiar contenedores previos si existen
    sudo docker rm -f windows || true
    
    # Ejecutar Windows 11 en Docker
    # Usamos una configuración más robusta y desatendida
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

    echo "✅ Proceso iniciado en segundo plano. Revisa setup.log para más detalles."
}

# Ejecutar si se pasa el flag --run
if [ "$1" == "--run" ]; then
    run_rdp
fi
