<p align="center">
  <img src="assets/banner.svg" alt="Anubis AI - agente de código con IA" width="100%">
</p>

<p align="center">
  <a href="../../releases/latest"><img alt="Última versión" src="https://img.shields.io/github/v/release/anubisia/AnubisAI?style=for-the-badge&color=7c5cff&labelColor=04050c&label=versi%C3%B3n"></a>
  <img alt="Plataformas" src="https://img.shields.io/badge/plataforma-Windows%20%7C%20Linux-7c5cff?style=for-the-badge&labelColor=04050c">
  <a href="https://anubisai.co"><img alt="anubisai.co" src="https://img.shields.io/badge/anubisai.co-abrir-7c5cff?style=for-the-badge&labelColor=04050c"></a>
</p>

<p align="center">
  <a href="README.md">English</a> · <b>Español</b> ·
  <a href="docs/usage.es.md">Guía de uso</a> ·
  <a href="https://docs.anubisai.co">Documentación de la API</a> ·
  <a href="SECURITY.md">Seguridad</a>
</p>

---

## Qué es Anubis AI

**Anubis AI** es un agente de escritorio y de terminal que lee, escribe, edita y ejecuta código en tu equipo. Funciona directamente con tu cuenta de [Anubis AI](https://anubisai.co): un solo proveedor, un endpoint fijo y una lista en vivo de los modelos que puedes usar, con sus precios.

| | |
|---|---|
| **Inicia sesión, no pegues** | Entra con el correo y la contraseña de tu cuenta de Anubis AI. Sin clave API que copiar, útil en máquinas virtuales sin portapapeles. Una clave `sk-anubis-…` sigue funcionando. |
| **Modelos y precios en vivo** | La lista de modelos y sus precios se leen de tu cuenta y se actualizan solos. DeepSeek es el modelo por defecto. |
| **Pago por token** | Saldo prepago en USD, cobro exacto por petición. Sin suscripción. |
| **Agente completo** | Proyectos, sesiones, herramientas, servidores MCP, skills, plugins, terminal, worktrees y panel de navegador. |
| **Independiente** | Carpeta de instalación, datos, puerto del servicio y esquema de enlaces propios. Convive con otras herramientas sin compartir ajustes. |

## Instalar

### Windows 10/11 (x64 y ARM64)

```powershell
irm https://raw.githubusercontent.com/anubisia/AnubisAI/main/install.ps1 | iex
```

O descarga `anubis-win-x64.exe` (`anubis-win-arm64.exe` en ARM) desde [Releases](../../releases/latest) y ejecútalo.

> [!NOTE]
> El instalador aún no está firmado, así que Windows SmartScreen puede mostrar *«Windows protegió su PC»*. Elige **Más información → Ejecutar de todas formas**. Comprueba la descarga con la suma de verificación de abajo si quieres asegurarte.

### Linux (x86_64 y arm64)

```bash
curl -fsSL https://raw.githubusercontent.com/anubisia/AnubisAI/main/install.sh | bash
```

O elige el paquete de tu distribución en [Releases](../../releases/latest):

| Formato | Ficheros | Instalación |
|---|---|---|
| AppImage (cualquier distro) | `anubis-linux-x86_64.AppImage`, `anubis-linux-arm64.AppImage` | `chmod +x anubis-linux-*.AppImage && ./anubis-linux-*.AppImage` |
| Debian / Ubuntu / Mint | `anubis-linux-amd64.deb`, `anubis-linux-arm64.deb` | `sudo apt install ./anubis-linux-amd64.deb` |
| Fedora / openSUSE / RHEL | `anubis-linux-x86_64.rpm`, `anubis-linux-aarch64.rpm` | `sudo dnf install ./anubis-linux-x86_64.rpm` |

En Ubuntu 22.04 y posteriores el AppImage necesita `libfuse2` (`sudo apt install libfuse2`); el `.deb` no.

### Comprueba tu descarga

Cada versión incluye un fichero `SHA256SUMS`. Los scripts de instalación lo comprueban solos. A mano:

```powershell
# Windows
(Get-FileHash anubis-win-x64.exe -Algorithm SHA256).Hash.ToLower()
```

```bash
# Linux
sha256sum -c --ignore-missing SHA256SUMS
```

El valor debe coincidir con la línea de tu fichero en `SHA256SUMS`.

### Instalar una versión concreta

```powershell
$env:ANUBIS_VERSION = '0.1.3'; irm https://raw.githubusercontent.com/anubisia/AnubisAI/main/install.ps1 | iex
```

```bash
ANUBIS_VERSION=0.1.3 curl -fsSL https://raw.githubusercontent.com/anubisia/AnubisAI/main/install.sh | bash
```

## Primer uso

1. Abre **Anubis AI**.
2. Ve a **Ajustes → Proveedores → Anubis AI → Conectar**.
3. Escribe el **correo y la contraseña** de tu cuenta (o pega una clave API).
4. Empieza a trabajar. El modelo por defecto es Anubis DeepSeek.

¿Aún sin cuenta? Créala en **[anubisai.co](https://anubisai.co)** y recarga saldo allí. La guía completa está en la [guía de uso](docs/usage.es.md).

## Desinstalar

- **Windows**: Ajustes → Aplicaciones → *Anubis AI* → Desinstalar.
- **Linux**: `sudo apt remove anubis-ai` / `sudo dnf remove anubis-ai`, o borra `~/.local/bin/anubis-ai`.

Tus sesiones están en una carpeta de datos aparte (`%APPDATA%\co.anubisai.desktop` en Windows, `~/.config/co.anubisai.desktop` en Linux); bórrala también para una eliminación completa.

## Seguridad

- La app solo habla con los servidores de Anubis AI por TLS.
- Tu contraseña se envía una vez, al iniciar sesión, para cambiarla por una clave API ligada a tu equipo. La contraseña **no se guarda**; solo la clave, en la carpeta de datos de la app.
- Puedes revocar la clave del equipo cuando quieras desde la sección de claves API de tu cuenta.

¿Has encontrado una vulnerabilidad? Lee [SECURITY.md](SECURITY.md).

## Términos

El uso de Anubis AI y del servicio se rige por los [Términos del servicio](https://anubisai.co/terminos), la [Política de privacidad](https://anubisai.co/privacidad) y la [Política de cookies](https://anubisai.co/cookies). Eres responsable de lo que generas y ejecutas.

El software de terceros incluido en Anubis AI está en [NOTICE](NOTICE).

---

<p align="center"><sub>© 2026 Anubis AI · <a href="https://anubisai.co">anubisai.co</a></sub></p>
