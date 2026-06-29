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

Sigue estos pasos para tener tu RDP listo en segundos:

### 1. Configurar el Secreto (Solo una vez)
1.  Obtén tu clave en [Tailscale Auth Keys](https://login.tailscale.com/admin/settings/authkeys).
2.  En este repositorio, ve a **Settings** > **Secrets and variables** > **Codespaces**.
3.  Crea un secreto llamado `TAILSCALE_AUTHKEY` y pega tu clave.

### 2. Iniciar y Usar
1.  Haz clic en el botón verde **Code** > **Codespaces** > **Create codespace on master**.
2.  **¡Listo!** Todo se descargará e instalará solo en segundo plano.
3.  Puedes ver el proceso abriendo el puerto **8006** en la pestaña "Ports".
4.  Conéctate por RDP usando la IP de Tailscale (Usuario: `admin`, Clave: `admin@123`).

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
