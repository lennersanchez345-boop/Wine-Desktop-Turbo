# 🚀 Windows 11 Ultra-Fast RDP
### Tu Escritorio en la Nube Instantáneo y Totalmente Automatizado

![Windows 11 RDP Showcase](images/windows11_rdp.webp)

## ❓ ¿Qué es este proyecto?
Es una solución de infraestructura automatizada que despliega un entorno completo de **Windows 11 Pro** en la nube de GitHub. Utiliza contenedores Docker optimizados y una red VPN privada (Tailscale) para ofrecerte un escritorio remoto potente, seguro y gratuito en cuestión de segundos.

## 💡 ¿Qué problemas resuelve?
*   **Limitaciones de Hardware:** Si tu PC es lento, puedes usar este RDP que corre sobre servidores de alto rendimiento de GitHub.
*   **Seguridad y Privacidad:** Proporciona un entorno aislado para navegar o probar software sin poner en riesgo tu equipo personal.
*   **Acceso desde cualquier lugar:** Puedes entrar a tu Windows desde un móvil, tablet u otro PC con solo una conexión a internet.
*   **Configuración Compleja:** Elimina la necesidad de instalar sistemas operativos manualmente; todo se hace con un solo clic.

## 🎯 ¿Para qué sirve?
*   **Desarrollo de Software:** Compila y prueba aplicaciones en un entorno Windows limpio.
*   **Pruebas de Seguridad:** Ejecuta archivos sospechosos en un entorno controlado y desechable.
*   **Navegación Anónima:** Usa una IP diferente y un navegador limpio para tus actividades.
*   **Uso de Herramientas Windows:** Accede a programas que solo funcionan en Windows desde un Mac o Linux.

## ⏳ ¿Cuánto dura activo?
*   **Sesiones Activas:** GitHub Codespaces permite sesiones de larga duración mientras estés interactuando con él.
*   **Auto-apagado:** Por defecto, si no hay actividad, el Codespace se detendrá tras **30 minutos** para ahorrar recursos, pero puedes reiniciarlo instantáneamente.
*   **Persistencia:** Tus archivos y configuraciones se guardan. Aunque el RDP se detenga, al volver a entrar, todo estará tal como lo dejaste.
*   **Límites Mensuales:** GitHub ofrece hasta **60 horas gratuitas al mes** (en el plan básico), lo cual es más que suficiente para la mayoría de tareas diarias.

---

## 🌟 Características Técnicas

| Característica | Detalle |
| :--- | :--- |
| **🚀 Velocidad** | Listo en < 30 segundos gracias a Prebuilds. |
| **🧠 Potencia** | Hasta 4 núcleos de CPU y 8GB de RAM. |
| **🔒 Red** | Cifrado punto a punto con Tailscale. |
| **🌐 Acceso** | RDP estándar y VNC vía Web. |

---

## 📸 Vista Previa

### Entorno de Gestión (Codespaces)
![Codespaces View](images/codespaces_view.webp)

### Red Privada (Tailscale)
![Tailscale View](images/tailscale_view.png)

---

## 🛠️ Configuración Rápida (Solo una vez)

1.  **Tailscale Key:** Obtén tu clave en [Tailscale Auth Keys](https://login.tailscale.com/admin/settings/authkeys).
2.  **GitHub Secret:** En este repositorio, ve a **Settings** > **Secrets** > **Codespaces** y añade `TAILSCALE_AUTHKEY`.
3.  **¡Lanzar!:** Haz clic en el botón verde **Code** > **Codespaces** > **Create codespace on master**.

---

## 🚀 Conexión
*   **Vía Web:** Abre el puerto `8006` en la pestaña "Ports".
*   **Vía RDP:** Usuario: `admin` | Contraseña: `admin@123` | Host: `codespace-rdp`

---
*Optimizado para máxima eficiencia y rendimiento.*
