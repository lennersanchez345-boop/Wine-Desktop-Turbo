#!/bin/bash

# Instalar Docker si no está presente (Codespaces ya lo tiene, pero es buena práctica)
# if ! command -v docker &> /dev/null
# then
#     echo "Docker no está instalado. Instalando Docker..."
#     curl -fsSL https://get.docker.com -o get-docker.sh
#     sudo sh get-docker.sh
#     sudo usermod -aG docker $USER
#     newgrp docker
# fi

echo "Iniciando la configuración de Windows RDP en Docker..."

# Iniciar el contenedor de Windows 11 usando docker-compose
sudo docker-compose up -d

echo "Contenedor de Windows 11 iniciado. Esperando a que el RDP esté disponible..."

# Instalar Tailscale (ya se maneja en .devcontainer/devcontainer.json postCreateCommand)
# echo "Instalando Tailscale..."
# curl -fsSL https://tailscale.com/install.sh | sh
# sudo tailscale up --authkey=$TAILSCALE_AUTHKEY --hostname codespace-rdp

echo "Configuración completada. Puedes conectarte vía RDP usando la IP de Tailscale y las credenciales admin/admin@123."
