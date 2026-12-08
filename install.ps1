# Anubis AI installer for Windows.
# Downloads the installer from GitHub Releases, verifies its SHA-256 and runs it.
#   irm https://raw.githubusercontent.com/anubisia/AnubisAI/main/install.ps1 | iex
$ErrorActionPreference = 'Stop'
$ProgressPreference = 'SilentlyContinue'

$repo = 'anubisia/AnubisAI'
$base = if ($env:ANUBIS_VERSION) { "https://github.com/$repo/releases/download/v$($env:ANUBIS_VERSION)" }
        else { "https://github.com/$repo/releases/latest/download" }
$arch = if ($env:PROCESSOR_ARCHITECTURE -eq 'ARM64') { 'arm64' } else { 'x64' }
$name = "anubis-win-$arch.exe"
$file = Join-Path $env:TEMP $name

Write-Host '> Downloading Anubis AI...' -ForegroundColor Magenta
Invoke-WebRequest -Uri "$base/$name" -OutFile $file
$sums = (Invoke-WebRequest -Uri "$base/SHA256SUMS").Content
$expected = ($sums -split "`n" | Where-Object { $_ -match [regex]::Escape($name) } | Select-Object -First 1) -split '\s+' | Select-Object -First 1
if (-not $expected) { Remove-Item $file -Force; throw 'Checksum for the installer not found.' }
$actual = (Get-FileHash -Algorithm SHA256 $file).Hash.ToLower()
if ($actual -ne $expected.ToLower()) { Remove-Item $file -Force; throw 'Checksum mismatch. The download was discarded.' }

Write-Host '> Checksum OK. Starting the installer...' -ForegroundColor Green
Start-Process -FilePath $file -Wait
Remove-Item $file -Force -ErrorAction SilentlyContinue