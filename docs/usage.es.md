# Guía de uso de Anubis AI

[English](usage.md) · [Español](usage.es.md) · [Volver al README](../README.es.md)

## 1. Crea tu cuenta

Ve a [anubisai.co](https://anubisai.co) → **Crear cuenta** con un correo y una contraseña segura. Después recarga saldo desde tu panel. Las peticiones que no puedes pagar se detienen antes de ejecutarse, así que nunca hay sorpresas en la factura.

## 2. Instala Anubis AI

Sigue la [sección de instalación](../README.es.md#instalar). Se admiten Windows y Linux.

## 3. Conecta tu cuenta

1. Abre Anubis AI y ve a **Ajustes → Proveedores**.
2. En **Anubis AI**, elige **Conectar**.
3. Elige el método de acceso:

   | Método | Cuándo usarlo |
   |---|---|
   | **Correo y contraseña** | La forma fácil. Escríbelos a mano; no hay nada que copiar. La app los cambia por una clave API ligada a este equipo. |
   | **Clave API** | Si ya creaste una clave `sk-anubis-…` en tu cuenta. |

Tu contraseña se usa una vez y nunca se guarda. Si vuelves a iniciar sesión en el mismo equipo, la clave anterior se sustituye.

## 4. Elige un modelo

Abre el selector de modelo en la caja de texto. La lista viene en vivo del servicio, con el tamaño de contexto y los precios. **Anubis DeepSeek** viene seleccionado por defecto y es la opción recomendada para programar.

## 5. Trabaja en un proyecto

1. Abre una carpeta de proyecto desde la pantalla de inicio.
2. Describe la tarea en la caja de texto. Anubis AI lee archivos, los edita y ejecuta comandos en tu proyecto.
3. Revisa los cambios que propone y conserva los que te gusten.

Puedes tener varias sesiones por proyecto y usar **Espacios de trabajo** para trabajar en worktrees de git separados a la vez.

## 6. Amplíalo

En **Ajustes → Extensiones** puedes añadir servidores MCP, skills y plugins.

## 7. Vigila tu saldo

Cada respuesta muestra su uso de tokens y su coste. Tu saldo actual está siempre en tu panel de [anubisai.co](https://anubisai.co).

## Solución de problemas

| Problema | Qué hacer |
|---|---|
| *Correo o contraseña incorrectos* | Usa las credenciales de tu cuenta de Anubis AI. Tras varios fallos el acceso se bloquea unos minutos. |
| *402 / saldo insuficiente* | Recarga saldo en tu panel. |
| *No aparece un modelo* | Revisa tu conexión; la lista se actualiza cada pocos minutos. Reconecta en Ajustes → Proveedores. |
| *Windows protegió su PC* | El instalador aún no está firmado. **Más información → Ejecutar de todas formas**, tras comprobar la [suma de verificación](../README.es.md#comprueba-tu-descarga). |
| *Empezar de cero* | Desconecta el proveedor en Ajustes → Proveedores, o borra la carpeta de datos (ver [Desinstalar](../README.es.md#desinstalar)). |

¿Necesitas ayuda? Escribe al bot de soporte [@AnubisAiapp](https://t.me/AnubisAiapp) en Telegram.