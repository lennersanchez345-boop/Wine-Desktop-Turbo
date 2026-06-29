# 🚀 Windows 11 Ultra-Fast RDP (GitHub Codespaces + Tailscale)

Esta es una versión profesional y optimizada para desplegar un RDP de Windows 11 de alto rendimiento de forma casi instantánea.

## 🌟 Mejoras Implementadas

*   **GitHub Codespaces Prebuilds:** Configurado para que el entorno esté listo sin esperas.
*   **Tailscale Official Feature:** Integración nativa y robusta para una conexión segura.
*   **MagicDNS Ready:** Conéctate usando nombres de dominio en lugar de IPs.
*   **Instalación Desatendida:** Windows 11 se configura solo, sin intervención manual.
*   **Validación de Secretos:** El sistema te avisa si falta alguna configuración.

## 🛠️ Configuración Rápida

### 1. Preparar Tailscale (Solo una vez)
1.  Genera una clave en [Tailscale Auth Keys](https://login.tailscale.com/admin/settings/authkeys).
2.  **IMPORTANTE:** Habilita **MagicDNS** en tu [Panel de Tailscale](https://login.tailscale.com/admin/dns) para usar nombres de dominio.

### 2. Configurar Secretos en GitHub
1.  En este repositorio, ve a **Settings** > **Secrets and variables** > **Codespaces**.
2.  Crea un secreto llamado `TAILSCALE_AUTHKEY` y pega tu clave.

### 3. Activar Prebuilds (Recomendado)
Para que el inicio sea instantáneo:
1.  Ve a **Settings** > **Codespaces** > **Prebuild configurations**.
2.  Haz clic en **Set up prebuild** y sigue los pasos para la rama `master`.

## 🚀 Cómo Usar

1.  Haz clic en el botón verde **Code** > **Codespaces** > **Create codespace on master**.
2.  Espera unos segundos a que el entorno se levante.
3.  **Conexión:**
    *   **Vía Web:** Abre el puerto **8006** en la pestaña "Ports" para ver el proceso.
    *   **Vía RDP:** Usa tu cliente favorito (Microsoft Remote Desktop) con:
        *   **Host:** `codespace-rdp` (Si usas MagicDNS) o la IP de Tailscale.
        *   **Usuario:** `admin`
        *   **Contraseña:** `admin@123`

---
*Desarrollado con optimizaciones avanzadas para máxima velocidad.*
