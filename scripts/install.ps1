# linux-forge installer for Windows (PowerShell)
# Usage:
#   .\scripts\install.ps1 [-AutoUp] [-Ref main] [-InstallDir "$env:USERPROFILE\.linux-forge"] [-DryRun]

param(
  [switch]$AutoUp,
  [switch]$DryRun,
  [string]$Ref = "main",
  [string]$InstallDir = (Join-Path $env:USERPROFILE ".linux-forge")
)

$ErrorActionPreference = "Stop"
$RepoUrl = if ($env:LINUX_FORGE_REPO) { $env:LINUX_FORGE_REPO } else { "https://github.com/WhoisMonesh/linux-forge.git" }

function Write-LF([string]$Msg) { Write-Host "[linux-forge] $Msg" -ForegroundColor Green }
function Exec-OrDry([scriptblock]$Action, [string]$Desc) {
  if ($DryRun) { Write-Host "[dry-run] $Desc" -ForegroundColor Yellow } else { & $Action }
}

Write-LF "Detected Windows ($([System.Runtime.InteropServices.RuntimeInformation]::OSArchitecture))"

foreach ($tool in @("git", "go", "node")) {
  if (-not (Get-Command $tool -ErrorAction SilentlyContinue)) {
    throw "Missing required tool '$tool'. Install it via winget (e.g. winget install GoLang.Go / OpenJS.NodeJS.LTS / Git.Git) and re-run."
  }
}

$hasPython = [bool](Get-Command python -ErrorAction SilentlyContinue)

if (Test-Path (Join-Path $InstallDir ".git")) {
  Write-LF "Updating existing installation at $InstallDir ($Ref)..."
  Exec-OrDry { git -C $InstallDir fetch --all --tags } "git fetch"
  Exec-OrDry { git -C $InstallDir checkout $Ref } "git checkout $Ref"
  Exec-OrDry { git -C $InstallDir pull --ff-only origin $Ref } "git pull"
} elseif ((Test-Path ".\lf") -and (Test-Path ".\banks")) {
  Write-LF "Installing from local checkout: $(Get-Location)"
  if ((Get-Location).Path -ne $InstallDir) {
    Exec-OrDry { New-Item -ItemType Directory -Force -Path $InstallDir | Out-Null } "mkdir $InstallDir"
    Exec-OrDry { Copy-Item -Recurse -Force ".\*" $InstallDir } "copy repo to $InstallDir"
  }
} else {
  Write-LF "Cloning $RepoUrl ($Ref) into $InstallDir..."
  Exec-OrDry { git clone --branch $Ref --depth 1 $RepoUrl $InstallDir } "git clone"
}

if (-not $DryRun) {
  Push-Location $InstallDir
  try {
    if ($hasPython -and (Test-Path "scripts\validate_all_labs.py")) {
      Write-LF "Validating all labs..."
      python scripts\validate_all_labs.py
    }
    Write-LF "Building lf-server.exe (zero external Go deps)..."
    New-Item -ItemType Directory -Force -Path "bin" | Out-Null
    go build -o bin\lf-server.exe .\cmd\lf-server

    Write-LF "Building React + xterm.js UI..."
    Push-Location web
    try {
      npm install --no-audit --no-fund
      npm run build
    } finally {
      Pop-Location
    }
  } finally {
    Pop-Location
  }
}

# Create convenient wrapper in %LOCALAPPDATA%\linux-forge\bin
$BinDir = Join-Path $env:LOCALAPPDATA "linux-forge\bin"
$Wrapper = Join-Path $BinDir "linux-forge.cmd"
Exec-OrDry {
  New-Item -ItemType Directory -Force -Path $BinDir | Out-Null
  @"
@echo off
cd /d "$InstallDir"
bin\lf-server.exe -addr :8091 %*
"@ | Set-Content -Path $Wrapper -Encoding ASCII
} "write wrapper $Wrapper"

Write-LF "Installation complete!"
if ($AutoUp -and -not $DryRun) {
  Write-LF "Starting linux-forge at http://localhost:8091 ..."
  Start-Process "http://localhost:8091"
  Push-Location $InstallDir
  & ".\bin\lf-server.exe" -addr :8091
  Pop-Location
} else {
  Write-Host ""
  Write-Host "  Start anytime:   $Wrapper"
  Write-Host "  Open browser:    http://localhost:8091"
  Write-Host "  Uninstall:       powershell -ExecutionPolicy Bypass -File $InstallDir\scripts\uninstall.ps1"
}
