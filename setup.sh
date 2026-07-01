#!/bin/bash

echo "🚀 Iniciando Wine Rápido Turbo (Versión Kasm Pro)..."

# 1. Limpiar rastro previo
sudo docker rm -f wine-desktop || true

# 2. Desplegar Wine mediante Kasm (Altamente estable para navegador)
# - Puerto 6901 es el estándar de Kasm para acceso web (lo mapeamos al 8080)
# - VNC_PW: Contraseña por defecto (password)
sudo docker run -d \
    --name wine-desktop \
    -p 8080:6901 \
    -e VNC_PW=password \
    -e MALLOC_ARENA_MAX=1 \
    --shm-size=512m \
    --restart unless-stopped \
    kasmweb/wine:1.14.0

echo "✅ ¡Servicio iniciado!"
echo "👉 Espera 15-20 segundos a que el sistema arranque totalmente."
echo "👉 Acceso Web: Puerto 8080"
echo "👉 Usuario: kasm_user | Contraseña: password"
