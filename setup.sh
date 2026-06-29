#!/bin/bash

echo "🚀 Restaurando Windows 11 - Modo Estable (Puerto 8006)..."

# 1. Limpiar rastro previo para evitar conflictos de puertos o volúmenes corruptos
sudo docker rm -f windows || true

# 2. Desplegar Windows 11 (Versión comprobada y estable)
# - VERSION="11": Reversión a la versión que funcionaba.
# - NO_VNC_AUTH: Acceso directo sin errores 401.
# - RAM/CPU: Mantenemos 6GB / 4 Cores para fluidez.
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

echo "✅ ¡Restauración completada!"
echo "👉 El escritorio de Windows 11 se cargará en unos segundos en el puerto 8006."
