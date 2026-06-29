# 🚀 Windows 11 Ultra-Fast RDP
### Tu Escritorio en la Nube Instantáneo y Totalmente Automatizado

![Windows 11 RDP Showcase](images/windows11_rdp.webp)

Este repositorio proporciona una solución profesional para desplegar un entorno de **Windows 11 Pro** en la nube de forma casi instantánea utilizando **GitHub Codespaces** y **Tailscale**.

---

## 🌟 Características Principales

| Característica | Descripción |
| :--- | :--- |
| **🚀 Instantáneo** | Gracias a los **Prebuilds**, tu entorno está listo en segundos. |
| **🤖 100% Automático** | Entrar y listo. Sin comandos manuales ni configuraciones complejas. |
| **🔒 Seguro** | Conexión cifrada punto a punto mediante **Tailscale VPN**. |
| **🌐 MagicDNS** | Accede por nombre (`codespace-rdp`) en lugar de direcciones IP. |

---

## 📸 Vista Previa del Sistema

### 1. Entorno de Codespaces
El motor que hace posible la magia. Un entorno de alto rendimiento con Docker integrado.
![Codespaces View](images/codespaces_view.webp)

### 2. Conexión Segura (Tailscale)
Gestión de red profesional para que tu conexión sea privada y estable.
![Tailscale View](images/tailscale_view.png)

---

## 🛠️ Configuración Rápida (Solo una vez)

1.  **Tailscale Key:** Genera una clave en [Tailscale Auth Keys](https://login.tailscale.com/admin/settings/authkeys).
2.  **GitHub Secret:** En este repositorio, ve a **Settings** > **Secrets** > **Codespaces** y añade `TAILSCALE_AUTHKEY`.
3.  **¡Lanzar!:** Haz clic en el botón verde **Code** > **Codespaces** > **Create codespace on master**.

---

## 🚀 Cómo Conectarse

Una vez que el Codespace esté activo:
*   **Vía Web (VNC):** Abre el puerto `8006` en la pestaña "Ports".
*   **Vía RDP:** Usa cualquier cliente (Microsoft Remote Desktop) con:
    *   **Host:** `codespace-rdp` (con MagicDNS activo) o la IP de Tailscale.
    *   **Usuario:** `admin`
    *   **Contraseña:** `admin@123`

---
*Desarrollado para máxima velocidad y simplicidad.*
