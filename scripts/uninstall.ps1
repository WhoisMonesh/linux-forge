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

# 2. Clean ALL linux-forge Docker & Podman resources (compose stacks, containers, volumes, networks, images)
if (Get-Command docker -ErrorAction SilentlyContinue) {
  docker info *> $null
  if ($LASTEXITCODE -eq 0) {
    Write-Host "==> Removing linux-forge Docker containers, volumes, networks & images" -ForegroundColor Cyan
    $composeExe = $null
    $composePrefix = @()
    docker compose version *> $null
    if ($LASTEXITCODE -eq 0) {
      $composeExe = "docker"
      $composePrefix = @("compose")
    } elseif (Get-Command docker-compose -ErrorAction SilentlyContinue) {
      $composeExe = "docker-compose"
      $composePrefix = @()
    }
    foreach ($rel in @("deploy\linux\compose.yaml", "deploy\k3s\compose.yaml", "deploy\topology\docker-compose.yml")) {
      $cfg = Join-Path $InstallDir $rel
      if ((Test-Path $cfg) -and $composeExe) {
        $label = ("$composeExe $($composePrefix -join ' ') -f $cfg down -v --remove-orphans").Trim()
        Invoke-Step $label { & $composeExe @composePrefix -f $cfg down -v --remove-orphans 2>$null }
      }
    }
    $protoRoot = "HKCU:\Software\Classes\linux-forge"
    if (Test-Path $protoRoot) {
      Invoke-Step "Remove-Item -Recurse -Force $protoRoot" { Remove-Item -Recurse -Force $protoRoot }
    }
    Invoke-Step "Remove linux-forge Docker containers/volumes/networks/images" {
      docker ps -aq --filter "label=com.linux-forge.managed=true" | ForEach-Object { docker rm -f $_ 2>$null }
      docker ps -aq --filter "name=linux-forge" | ForEach-Object { docker rm -f $_ 2>$null }
      docker volume ls -q --filter "label=com.linux-forge.managed=true" | ForEach-Object { docker volume rm -f $_ 2>$null }
      docker volume rm -f linux-forge-workspace 2>$null
      docker network ls -q --filter "label=com.linux-forge.managed=true" | ForEach-Object { docker network rm $_ 2>$null }
      docker network rm linux-forge-net 2>$null
      docker images -q "linux-forge/*" | ForEach-Object { docker rmi -f $_ 2>$null }
    }
    Write-Host "  ✓ Docker resources cleaned" -ForegroundColor Green
  }
}
if (Get-Command podman -ErrorAction SilentlyContinue) {
  podman info *> $null
  if ($LASTEXITCODE -eq 0) {
    Write-Host "==> Removing linux-forge Podman containers, volumes, networks & images" -ForegroundColor Cyan
    $cfg = Join-Path $InstallDir "deploy\linux\compose.yaml"
    if (Test-Path $cfg) {
      Invoke-Step "podman compose down -v" { podman compose -f $cfg down -v --remove-orphans 2>$null }
    }
    Invoke-Step "Remove linux-forge Podman containers/volumes/networks/images" {
      podman ps -aq --filter "label=com.linux-forge.managed=true" | ForEach-Object { podman rm -f $_ 2>$null }
      podman ps -aq --filter "name=linux-forge" | ForEach-Object { podman rm -f $_ 2>$null }
      podman volume ls -q --filter "label=com.linux-forge.managed=true" | ForEach-Object { podman volume rm -f $_ 2>$null }
      podman network ls -q --filter "label=com.linux-forge.managed=true" | ForEach-Object { podman network rm $_ 2>$null }
      podman images -q "linux-forge/*" | ForEach-Object { podman rmi -f $_ 2>$null }
    }
    Write-Host "  ✓ Podman resources cleaned" -ForegroundColor Green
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
