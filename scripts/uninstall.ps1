param(
  [switch]$DryRun,
  [switch]$KeepRuntime,
  [switch]$RemoveRuntime
)

$ErrorActionPreference = "Stop"
$InstallDir = if ($env:LINUX_FORGE_HOME) { $env:LINUX_FORGE_HOME } else { Join-Path $HOME ".linux-forge" }
$BinDir = if ($env:LINUX_FORGE_BIN) { $env:LINUX_FORGE_BIN } else { Join-Path $HOME ".local\bin" }
$ShimPath = Join-Path $BinDir "linux-forge.cmd"

Write-Host @'
  _ _                        __                      
 | (_)_ __  _   ___  __     / _| ___  _ __ __ _  ___ 
 | | | '_ \| | | \ \/ /____| |_ / _ \| '__/ _` |/ _ \
 | | | | | | |_| |>  <_____|  _| (_) | | | (_| |  __/
 |_|_|_| |_|\__,_/_/\_\    |_|  \___/|_|  \__, |\___|
                                          |___/      
'@ -ForegroundColor Green
Write-Host "  Complete Cleanup / Uninstaller  |  Windows`n" -ForegroundColor White

function Invoke-Step([string]$Label, [scriptblock]$Action) {
  if ($DryRun) { Write-Host "  [dry-run] $Label" -ForegroundColor Yellow } else { & $Action }
}

if (-not $DryRun -and -not $KeepRuntime -and -not $RemoveRuntime) {
  Write-Host "  Choose cleanup mode:" -ForegroundColor White
  Write-Host "    1) Remove linux-forge & keep runtimes  (Recommended — backs up history.json, keeps Docker/Rancher/Podman)" -ForegroundColor Green
  Write-Host "    2) Remove EVERYTHING                   (Also deletes .data\ & uninstalls Docker / Rancher / Podman)"
  $pick = Read-Host "  Select [1-2] (default 1)"
  if ($pick -eq "2") { $RemoveRuntime = $true }
  Write-Host ""
}

# 1. Stop running lf-server.exe
Write-Host "==> Stopping running linux-forge processes" -ForegroundColor Cyan
Invoke-Step "Stop-Process lf-server" {
  Get-Process -Name "lf-server" -ErrorAction SilentlyContinue | Stop-Process -Force
}
Write-Host "  ✓ Server stopped" -ForegroundColor Green

# 2. Clean optional Docker Compose stack
if (Get-Command docker -ErrorAction SilentlyContinue) {
  docker info *> $null
  if ($LASTEXITCODE -eq 0) {
    $cfg = Join-Path $InstallDir "deploy\linux\compose.yaml"
    if (Test-Path $cfg) {
      Write-Host "==> Removing optional linux-forge Docker containers" -ForegroundColor Cyan
      Invoke-Step "docker compose down -v" { docker compose -f $cfg down -v --remove-orphans 2>$null }
      Write-Host "  ✓ Docker resources cleaned" -ForegroundColor Green
    }
  }
}

# 3. Backup history if keeping runtime/data
$hist = Join-Path $InstallDir ".data\history.json"
if (-not $RemoveRuntime -and (Test-Path $hist)) {
  $backup = Join-Path $HOME "linux-forge-history-backup.json"
  Write-Host "==> Backing up attempt history" -ForegroundColor Cyan
  Invoke-Step "Copy history.json to $backup" { Copy-Item -Force $hist $backup }
  Write-Host "  ✓ Saved backup to $backup" -ForegroundColor Green
}

# 4. Uninstall Scoop package if present
if (Get-Command scoop -ErrorAction SilentlyContinue) {
  $scoopList = scoop list linux-forge 2>$null | Out-String
  if ($scoopList -match "linux-forge") {
    Write-Host "==> Uninstalling Scoop package" -ForegroundColor Cyan
    Invoke-Step "scoop uninstall linux-forge" { scoop uninstall linux-forge }
    Write-Host "  ✓ Removed Scoop linux-forge" -ForegroundColor Green
  }
}

# 5. Remove CLI shim & install directory
Write-Host "==> Removing local installation files" -ForegroundColor Cyan
if (Test-Path $ShimPath) {
  Invoke-Step "Remove-Item $ShimPath" { Remove-Item -Force $ShimPath }
  Write-Host "  ✓ Removed $ShimPath" -ForegroundColor Green
}
if (Test-Path $InstallDir) {
  Invoke-Step "Remove-Item $InstallDir" { Remove-Item -Recurse -Force $InstallDir }
  Write-Host "  ✓ Removed $InstallDir" -ForegroundColor Green
}

# 6. Clean $BinDir from User PATH
$userPath = [System.Environment]::GetEnvironmentVariable("Path", "User")
if ($userPath -and $userPath -like "*$BinDir*") {
  Write-Host "==> Cleaning $BinDir from User PATH" -ForegroundColor Cyan
  Invoke-Step "Remove $BinDir from User PATH" {
    $parts = $userPath -split ';' | Where-Object { $_ -and ($_ -ne $BinDir) }
    [System.Environment]::SetEnvironmentVariable("Path", ($parts -join ';'), "User")
  }
  Write-Host "  ✓ Cleaned User PATH" -ForegroundColor Green
}

# 7. Optional: remove Docker Desktop / Rancher Desktop / Podman Desktop (-RemoveRuntime)
if ($RemoveRuntime) {
  Write-Host "==> Removing optional container runtimes (-RemoveRuntime)" -ForegroundColor Cyan
  if (Get-Command winget -ErrorAction SilentlyContinue) {
    foreach ($pkg in @("Docker.DockerDesktop", "suse.RancherDesktop", "RedHat.Podman-Desktop")) {
      $found = winget list --id $pkg 2>$null | Out-String
      if ($found -match [regex]::Escape($pkg)) {
        Invoke-Step "winget uninstall --id $pkg" {
          winget uninstall --id $pkg -e --accept-source-agreements
        }
      }
    }
  }
  $dockerCfg = Join-Path $HOME ".docker"
  if (Test-Path $dockerCfg) {
    Invoke-Step "Remove-Item $dockerCfg" { Remove-Item -Recurse -Force $dockerCfg }
  }
  Write-Host "  ✓ Container runtimes cleaned" -ForegroundColor Green
}

if ($DryRun) {
  Write-Host "`nDry run complete — nothing was deleted." -ForegroundColor Yellow
} else {
  Write-Host "`nlinux-forge has been completely removed from your system." -ForegroundColor Green
  if (-not $RemoveRuntime) {
    Write-Host "  (Optional container runtimes were kept. Re-run with -RemoveRuntime to remove them too.)"
  }
}
