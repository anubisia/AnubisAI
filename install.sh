#!/usr/bin/env bash
# Anubis AI installer for Linux (x86_64 and arm64).
# Downloads the AppImage from GitHub Releases, verifies its SHA-256 and installs it to ~/.local/bin/anubis-ai.
#   curl -fsSL https://raw.githubusercontent.com/anubisia/AnubisAI/main/install.sh | bash
set -euo pipefail

repo="anubisia/AnubisAI"
if [ -n "${ANUBIS_VERSION:-}" ]; then
  base="https://github.com/${repo}/releases/download/v${ANUBIS_VERSION}"
else
  base="https://github.com/${repo}/releases/latest/download"
fi

case "$(uname -m)" in
  x86_64|amd64) name="anubis-linux-x86_64.AppImage" ;;
  aarch64|arm64) name="anubis-linux-arm64.AppImage" ;;
  *) echo "Unsupported architecture: $(uname -m)" >&2; exit 1 ;;
esac

dest="${HOME}/.local/bin"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT

echo "> Downloading Anubis AI..."
curl -fL --proto '=https' --tlsv1.2 "${base}/${name}" -o "${tmp}/${name}"
curl -fsSL --proto '=https' --tlsv1.2 "${base}/SHA256SUMS" -o "${tmp}/SHA256SUMS"

expected="$(grep " ${name}\$" "${tmp}/SHA256SUMS" | cut -d' ' -f1)"
actual="$(sha256sum "${tmp}/${name}" | cut -d' ' -f1)"
if [ -z "$expected" ] || [ "$expected" != "$actual" ]; then
  echo "Checksum mismatch. Download discarded." >&2
  exit 1
fi

mkdir -p "$dest"
install -m 755 "${tmp}/${name}" "${dest}/anubis-ai"
echo "> Installed to ${dest}/anubis-ai"
case ":${PATH}:" in *":${dest}:"*) ;; *) echo "  Add ${dest} to your PATH to run it as: anubis-ai" ;; esac
echo "  If it does not start on Ubuntu 22.04+, install libfuse2 (sudo apt install libfuse2) or use the .deb."