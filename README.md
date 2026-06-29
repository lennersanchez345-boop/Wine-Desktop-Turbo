# Automatización de RDP con GitHub Codespaces y Tailscale

Este repositorio proporciona una configuración automatizada para desplegar un entorno de Escritorio Remoto (RDP) de Windows 11 utilizando GitHub Codespaces y Tailscale. Esto permite acceder a una instancia de Windows 11 de alto rendimiento directamente desde tu navegador o cliente RDP, con una conexión segura a través de Tailscale.

## Características

*   **Windows 11 en Docker:** Ejecuta Windows 11 dentro de un contenedor Docker, aprovechando la imagen `dockurr/windows`.
*   **GitHub Codespaces:** Utiliza GitHub Codespaces para un entorno de desarrollo en la nube preconfigurado y potente.
*   **Tailscale:** Asegura la conexión RDP a través de una VPN de malla, proporcionando acceso privado y estable.
*   **Automatización:** Configuración casi completamente automatizada al iniciar el Codespace.

## Requisitos Previos

*   Una cuenta de GitHub.
*   Una cuenta de Tailscale y la aplicación instalada en tu dispositivo local.
*   Un cliente RDP (por ejemplo, Microsoft Remote Desktop).
*   Una clave de autenticación de Tailscale (TAILSCALE_AUTHKEY) para la automatización.

## Configuración y Uso

Sigue estos pasos para configurar y acceder a tu entorno RDP de Windows 11:

### 1. Crear un Repositorio en GitHub

1.  Crea un nuevo repositorio **privado** en GitHub (por ejemplo, `windows-rdp-codespace`).
2.  Clona este repositorio (`github-rdp-automation`) en tu máquina local.
3.  Copia todos los archivos de este repositorio (`.devcontainer/`, `docker-compose.yml`, `setup.sh`, `README.md`) a tu nuevo repositorio de GitHub.
4.  Haz un `commit` y `push` de los archivos a tu repositorio en GitHub.

### 2. Configurar la Clave de Autenticación de Tailscale

Para que Tailscale se configure automáticamente, necesitas una clave de autenticación:

1.  Ve a tu panel de control de Tailscale (https://login.tailscale.com/admin/settings/authkeys).
2.  Genera una nueva clave de autenticación reutilizable o efímera.
3.  En tu repositorio de GitHub, ve a `Settings` > `Secrets and variables` > `Codespaces`.
4.  Haz clic en `New repository secret`.
5.  Nombra el secreto `TAILSCALE_AUTHKEY` y pega tu clave de autenticación de Tailscale como valor.

### 3. Iniciar GitHub Codespaces

1.  En tu repositorio de GitHub, haz clic en el botón `Code` y luego selecciona la pestaña `Codespaces`.
2.  Haz clic en `Create codespace on main`.
3.  GitHub Codespaces comenzará a aprovisionar el entorno. Esto puede tardar unos minutos, ya que instalará Docker-in-Docker, Tailscale y configurará el contenedor de Windows 11.
4.  Durante el proceso, se te pedirá que autorices Tailscale. Sigue las instrucciones en la terminal del Codespace para autenticar tu máquina en tu red Tailscale.

### 4. Acceder al RDP de Windows 11

Una vez que el Codespace esté listo y Tailscale esté configurado:

1.  Abre la aplicación Tailscale en tu dispositivo local.
2.  Verás tu Codespace listado como un dispositivo en tu red Tailscale. Copia la dirección IP asignada a este Codespace.
3.  Abre tu cliente RDP (por ejemplo, Microsoft Remote Desktop).
4.  Configura una nueva conexión con los siguientes detalles:
    *   **PC Name:** La dirección IP de Tailscale que copiaste.
    *   **User Name:** `admin`
    *   **Password:** `admin@123`
5.  Conéctate. Es posible que Windows 11 realice una configuración final al primer inicio.

¡Disfruta de tu entorno RDP de Windows 11 en la nube!
