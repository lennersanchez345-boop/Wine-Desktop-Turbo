#!/bin/bash

echo "🚀 Iniciando Wine Cloud Desktop (Modo Ultra-Ligero)..."

# 1. Limpiar cualquier rastro previo
sudo docker rm -f wine-desktop || true

# 2. Desplegar Wine Desktop optimizado
# Usamos una imagen que incluye Wine + noVNC para acceso directo por navegador
# Es mucho más rápida y consume menos recursos que un Windows completo
sudo docker run -d \
    --name wine-desktop \
    -p 8080:8080 \
    -v wine_data:/home/wineuser \
    -e DISPLAY_WIDTH=1280 \
    -e DISPLAY_HEIGHT=720 \
    --restart unless-stopped \
    scottyhardy/docker-remote-desktop

echo "✅ ¡Todo listo!"
echo "👉 El escritorio con Wine se abrirá en el puerto 8080."
echo "👉 Puedes instalar MetaTrader 5 o cualquier .exe directamente aquí."
