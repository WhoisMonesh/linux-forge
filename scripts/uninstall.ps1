# linux-forge uninstaller for Windows (PowerShell)
# Usage:
#   .\scripts\uninstall.ps1 [-KeepData | -RemoveAll] [-DryRun]

param(
  [switch]$KeepData,
  [switch]$RemoveAll,
  [switch]$DryRun,
  [string]$InstallDir = (Join-Path $env:USERPROFILE ".linux-forge")
)

$ErrorActionPreference = "Stop"
$BinDir = Join-Path $env:LOCALAPPDATA "linux-forge"

function Write-LF([string]$Msg) { Write-Host "[linux-forge] $Msg" -ForegroundColor Cyan }
function Exec-OrDry([scriptblock]$Action, [string]$Desc) {
  if ($DryRun) { Write-Host "[dry-run] $Desc" -ForegroundColor Yellow } else { & $Action }
}

$mode = if ($RemoveAll) { "all" } elseif ($KeepData) { "keep" } else {
  Write-Host "Choose uninstall mode for linux-forge:"
  Write-Host "  1) Remove linux-forge & back up history.json [Recommended]"
  Write-Host "  2) Remove EVERYTHING (app + .data/ sandbox & history)"
  $ans = Read-Host "Selection [1/2]"
  if ($ans -eq "2") { "all" } else { "keep" }
}

Write-LF "Stopping any running lf-server.exe process..."
Exec-OrDry { Get-Process -Name "lf-server" -ErrorAction SilentlyContinue | Stop-Process -Force } "Stop-Process lf-server"

$hist = Join-Path $InstallDir ".data\history.json"
if ($mode -eq "keep" -and (Test-Path $hist)) {
  $backup = Join-Path $env:USERPROFILE "linux-forge-history-backup.json"
  Write-LF "Backing up attempt history to $backup..."
  Exec-OrDry { Copy-Item -Force $hist $backup } "backup history.json"
}

if (Test-Path $BinDir) {
  Write-LF "Removing wrapper directory $BinDir..."
  Exec-OrDry { Remove-Item -Recurse -Force $BinDir } "remove $BinDir"
}

if (Test-Path $InstallDir) {
  Write-LF "Removing $InstallDir..."
  Exec-OrDry { Remove-Item -Recurse -Force $InstallDir } "remove $InstallDir"
} else {
  Write-LF "No install directory found at $InstallDir."
}

Write-LF "linux-forge uninstalled cleanly."
