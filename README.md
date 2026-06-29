# 🚀 Windows 11 Ultra-Fast RDP
### Tu Escritorio en la Nube Instantáneo y Totalmente Automatizado

![Windows 11 RDP Showcase](images/windows11_rdp.webp)

---

## ❓ ¿Qué es este proyecto?
Es una solución de infraestructura automatizada que despliega un entorno completo de **Windows 11 Pro** en la nube de GitHub. Utiliza contenedores Docker optimizados y una red VPN privada (Tailscale) para ofrecerte un escritorio remoto potente, seguro y gratuito en cuestión de segundos.

## 💡 ¿Qué problemas resuelve?
*   **Limitaciones de Hardware:** Si tu PC es lento, usa la potencia de los servidores de GitHub.
*   **Seguridad:** Entorno aislado para pruebas y navegación segura.
*   **Movilidad:** Accede a tu PC Windows desde cualquier lugar y dispositivo.

---

## 📖 Guía de Uso Paso a Paso (¡Actívalo en 2 minutos!)

Sigue estos sencillos pasos para tener tu propio Windows 11 en la nube:

### 1️⃣ Configuración de Red (Tailscale)
*   Crea una cuenta gratuita en [Tailscale](https://tailscale.com/).
*   Ve a **Settings** > **Auth Keys** y genera una **Auth Key**.
*   *(Opcional pero recomendado)*: Activa **MagicDNS** en el panel de Tailscale para usar nombres de host en lugar de IPs.

### 2️⃣ Configuración de Seguridad en GitHub
*   En este repositorio de GitHub, ve a la pestaña superior **Settings**.
*   En el menú lateral izquierdo, busca **Secrets and variables** > **Codespaces**.
*   Haz clic en **New repository secret**.
*   Nombre: `TAILSCALE_AUTHKEY` | Valor: Pega la clave que generaste en Tailscale.

### 3️⃣ Lanzamiento del RDP
*   Vuelve a la pestaña principal del código (**Code**).
*   Haz clic en el botón verde **Code** > pestaña **Codespaces** > **Create codespace on master**.
*   ¡Listo! Espera unos segundos a que se configure solo.

### 4️⃣ Cómo entrar a tu Windows
*   **Opción A (Navegador):** Ve a la pestaña **Ports** en la terminal de abajo y haz clic en el icono del globo en el puerto `8006`.
*   **Opción B (RDP Profesional):** Abre tu cliente RDP (Microsoft Remote Desktop) y conéctate a:
    *   **Host:** `codespace-rdp` (o la IP que verás en tu app de Tailscale).
    *   **Usuario:** `admin`
    *   **Contraseña:** `admin@123`

---

## ⏳ Duración y Límites
*   **Sesiones:** El Codespace se apaga tras 30 min de inactividad para ahorrar tus horas, pero puedes volver a encenderlo cuando quieras.
*   **Gratis:** GitHub te regala **60 horas al mes**.
*   **Persistencia:** Todo lo que guardes en el disco `C:` se mantendrá ahí la próxima vez que entres.

---

## ⭐ ¡Apoya el Proyecto!
Si este RDP te ha servido y te ha ahorrado tiempo, **¡por favor deja una estrella (Star) en este repositorio!** 🌟 

Esto ayuda a que más personas encuentren la herramienta y me motiva a seguir mejorándola. ¡Gracias por tu apoyo!

---
*Optimizado para máxima eficiencia y rendimiento.*
