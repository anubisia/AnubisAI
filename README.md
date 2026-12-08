<p align="center">
  <img src="assets/banner.svg" alt="Anubis AI - AI coding agent" width="100%">
</p>

<p align="center">
  <a href="../../releases/latest"><img alt="Latest release" src="https://img.shields.io/github/v/release/anubisia/AnubisAI?style=for-the-badge&color=7c5cff&labelColor=04050c&label=release"></a>
  <img alt="Platforms" src="https://img.shields.io/badge/platform-Windows%20%7C%20Linux-7c5cff?style=for-the-badge&labelColor=04050c">
  <a href="https://anubisai.co"><img alt="anubisai.co" src="https://img.shields.io/badge/anubisai.co-open-7c5cff?style=for-the-badge&labelColor=04050c"></a>
</p>

<p align="center">
  <b>English</b> · <a href="README.es.md">Español</a> ·
  <a href="docs/usage.md">Usage guide</a> ·
  <a href="https://docs.anubisai.co">API docs</a> ·
  <a href="SECURITY.md">Security</a>
</p>

---

## What is Anubis AI

**Anubis AI** is a desktop and terminal agent that reads, writes, edits and runs code on your machine. It works directly with your [Anubis AI](https://anubisai.co) account: one provider, one fixed endpoint, and a live list of the models you can use with their prices.

| | |
|---|---|
| **Sign in, don't paste** | Log in with the email and password of your Anubis AI account. No API key to copy, which is handy on virtual machines without a clipboard. An `sk-anubis-…` key still works. |
| **Live models and prices** | The model list and its prices are read from your account and refresh on their own. DeepSeek is the default model. |
| **Pay per token** | Prepaid balance in USD, exact billing per request. No subscription. |
| **Full agent** | Projects, sessions, tools, MCP servers, skills, plugins, terminal, worktrees and a browser pane. |
| **Independent** | Own install folder, data directory, service port and link scheme. It runs next to other tools without sharing settings. |

## Install

### Windows 10/11 (x64 and ARM64)

```powershell
irm https://raw.githubusercontent.com/anubisia/AnubisAI/main/install.ps1 | iex
```

Or download `anubis-win-x64.exe` (`anubis-win-arm64.exe` on ARM) from [Releases](../../releases/latest) and run it.

> [!NOTE]
> The installer is not code-signed yet, so Windows SmartScreen may show *"Windows protected your PC"*. Choose **More info → Run anyway**. Verify the download with the checksum below if you want to be sure.

### Linux (x86_64 and arm64)

```bash
curl -fsSL https://raw.githubusercontent.com/anubisia/AnubisAI/main/install.sh | bash
```

Or pick the package that fits your distribution from [Releases](../../releases/latest):

| Format | Files | Install |
|---|---|---|
| AppImage (any distro) | `anubis-linux-x86_64.AppImage`, `anubis-linux-arm64.AppImage` | `chmod +x anubis-linux-*.AppImage && ./anubis-linux-*.AppImage` |
| Debian / Ubuntu / Mint | `anubis-linux-amd64.deb`, `anubis-linux-arm64.deb` | `sudo apt install ./anubis-linux-amd64.deb` |
| Fedora / openSUSE / RHEL | `anubis-linux-x86_64.rpm`, `anubis-linux-aarch64.rpm` | `sudo dnf install ./anubis-linux-x86_64.rpm` |

On Ubuntu 22.04 and later an AppImage needs `libfuse2` (`sudo apt install libfuse2`); the `.deb` has no such requirement.

### Verify your download

Every release ships a `SHA256SUMS` file. The install scripts check it automatically. To check by hand:

```powershell
# Windows
(Get-FileHash anubis-win-x64.exe -Algorithm SHA256).Hash.ToLower()
```

```bash
# Linux
sha256sum -c --ignore-missing SHA256SUMS
```

The value must match the line for your file in `SHA256SUMS`.

### Install a specific version

```powershell
$env:ANUBIS_VERSION = '0.1.3'; irm https://raw.githubusercontent.com/anubisia/AnubisAI/main/install.ps1 | iex
```

```bash
ANUBIS_VERSION=0.1.3 curl -fsSL https://raw.githubusercontent.com/anubisia/AnubisAI/main/install.sh | bash
```

## First run

1. Open **Anubis AI**.
2. Go to **Settings → Providers → Anubis AI → Connect**.
3. Enter the **email and password** of your account (or paste an API key).
4. Start working. The default model is Anubis DeepSeek.

No account yet? Create one at **[anubisai.co](https://anubisai.co)** and top up your balance there. The complete walkthrough is in the [usage guide](docs/usage.md).

## Uninstall

- **Windows**: Settings → Apps → *Anubis AI* → Uninstall.
- **Linux**: `sudo apt remove anubis-ai` / `sudo dnf remove anubis-ai`, or delete `~/.local/bin/anubis-ai`.

Your sessions live in a separate data folder (`%APPDATA%\co.anubisai.desktop` on Windows, `~/.config/co.anubisai.desktop` on Linux); delete it too for a clean removal.

## Security

- The app talks only to Anubis AI servers over TLS.
- Your password is sent once, at sign-in, to exchange it for an API key tied to your device. The password is **not stored**; only the key is, in the app's data folder.
- You can revoke the device key at any time from the API keys section of your account.

Found a vulnerability? Read [SECURITY.md](SECURITY.md).

## Terms

Use of Anubis AI and of the service is governed by the [Terms of Service](https://anubisai.co/terminos), the [Privacy Policy](https://anubisai.co/privacidad) and the [Cookie Policy](https://anubisai.co/cookies). You are responsible for what you generate and run.

Third-party software included in Anubis AI is listed in [NOTICE](NOTICE).

---

<p align="center"><sub>© 2026 Anubis AI · <a href="https://anubisai.co">anubisai.co</a></sub></p>
