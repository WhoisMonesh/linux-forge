param(
  [string]$Ref = "main",
  [ValidateSet("", "sandbox", "docker", "rancher", "podman", "skip")]
  [string]$Runtime = "",
  [switch]$AutoUp,
  [switch]$DryRun,
  [switch]$Uninstall,
  [switch]$RemoveRuntime
)

$ErrorActionPreference = "Stop"

$RepoUrl = if ($env:LINUX_FORGE_REPO) { $env:LINUX_FORGE_REPO } else { "https://github.com/WhoisMonesh/linux-forge.git" }
$InstallDir = if ($env:LINUX_FORGE_HOME) { $env:LINUX_FORGE_HOME } else { Join-Path $HOME ".linux-forge" }
$BinDir = if ($env:LINUX_FORGE_BIN) { $env:LINUX_FORGE_BIN } else { Join-Path $HOME ".local\bin" }

Write-Host @'
  _ _                        __                      
 | (_)_ __  _   ___  __     / _| ___  _ __ __ _  ___ 
 | | | '_ \| | | \ \/ /____| |_ / _ \| '__/ _` |/ _ \
 | | | | | | |_| |>  <_____|  _| (_) | | | (_| |  __/
 |_|_|_| |_|\__,_/_/\_\    |_|  \___/|_|  \__, |\___|
                                          |___/      
'@ -ForegroundColor Green
Write-Host "  Automated Installer (Windows)  |  7,222 Unique Labs · 30 Tracks · 7 Roadmaps" -ForegroundColor White
Write-Host "  https://github.com/WhoisMonesh/linux-forge`n" -ForegroundColor DarkGray

function Step([string]$Msg) { Write-Host "==> $Msg" -ForegroundColor Cyan }
function Ok([string]$Msg)   { Write-Host "  ✓ $Msg" -ForegroundColor Green }
function Warn([string]$Msg) { Write-Host "  ! $Msg" -ForegroundColor Yellow }
function Invoke-Step([string]$Label, [scriptblock]$Action) {
  if ($DryRun) { Write-Host "  [dry-run] $Label" -ForegroundColor Yellow } else { & $Action }
}

if ($Uninstall) {
  $uScript = Join-Path $InstallDir "scripts\uninstall.ps1"
  if (Test-Path $uScript) {
    if ($RemoveRuntime) { & $uScript -RemoveRuntime } else { & $uScript }
  } else {
    Warn "uninstall.ps1 not found at $uScript. Run:"
    Write-Host "  irm https://raw.githubusercontent.com/WhoisMonesh/linux-forge/main/scripts/uninstall.ps1 | iex"
  }
  exit 0
}

function Install-OptionalRuntime([string]$Choice) {
  $hasWinget = [bool](Get-Command winget -ErrorAction SilentlyContinue)
  switch ($Choice) {
    "docker" {
      if (-not $hasWinget) { Warn "winget not found. Download Docker Desktop manually."; return }
      Step "Installing Docker Desktop via winget (optional real Ubuntu 24.04 container)..."
      Invoke-Step "winget install Docker.DockerDesktop" {
        winget install --id Docker.DockerDesktop -e --accept-package-agreements --accept-source-agreements
      }
    }
    "rancher" {
      if (-not $hasWinget) { Warn "winget not found. Download Rancher Desktop manually."; return }
      Step "Installing Rancher Desktop via winget..."
      Invoke-Step "winget install suse.RancherDesktop" {
        winget install --id suse.RancherDesktop -e --accept-package-agreements --accept-source-agreements
      }
    }
    "podman" {
      if (-not $hasWinget) { Warn "winget not found. Download Podman Desktop manually."; return }
      Step "Installing Podman Desktop via winget..."
      Invoke-Step "winget install RedHat.Podman-Desktop" {
        winget install --id RedHat.Podman-Desktop -e --accept-package-agreements --accept-source-agreements
      }
    }
    default {
      Ok "Using built-in isolated Root Linux Sandbox (zero Docker required)"
    }
  }
}

$arch = [System.Runtime.InteropServices.RuntimeInformation]::OSArchitecture
$ramGB = [math]::Round((Get-CimInstance Win32_ComputerSystem).TotalPhysicalMemory / 1GB)
Step "Detected system: Windows ($arch, ~${ramGB} GB RAM)"

if (Get-Command wsl -ErrorAction SilentlyContinue) { Ok "WSL available" }

Step "Checking prerequisites"
function Refresh-EnvPath {
  $env:Path = [System.Environment]::GetEnvironmentVariable("Path", "Machine") + ";" + [System.Environment]::GetEnvironmentVariable("Path", "User")
}

$prereqs = @(
  @{ Cmd = "git";    Id = "Git.Git";            Label = "Git for Windows";      Required = $true },
  @{ Cmd = "go";     Id = "GoLang.Go";          Label = "Go (>= 1.24)";         Required = $true },
  @{ Cmd = "node";   Id = "OpenJS.NodeJS.LTS";  Label = "Node.js LTS (>= 20)";  Required = $true },
  @{ Cmd = "python"; Id = "Python.Python.3.12"; Label = "Python 3 (validator)"; Required = $false }
)
foreach ($spec in $prereqs) {
  if (-not (Get-Command $spec.Cmd -ErrorAction SilentlyContinue)) {
    if (Get-Command winget -ErrorAction SilentlyContinue) {
      Step "Installing missing prerequisite: $($spec.Label) via winget..."
      Invoke-Step "winget install $($spec.Id)" {
        winget install --id $spec.Id -e --accept-package-agreements --accept-source-agreements
        Refresh-EnvPath
      }
    } elseif ($spec.Required) {
      throw "Missing required tool '$($spec.Label)'. Install it via winget ($($spec.Id)) or manually and re-run."
    } else {
      Warn "Optional prerequisite '$($spec.Label)' not found — skipping."
      continue
    }
  }
  if (-not $DryRun -and (Get-Command $spec.Cmd -ErrorAction SilentlyContinue)) {
    Ok "$($spec.Label) ready"
  }
}

if (-not $DryRun -and (Get-Command node -ErrorAction SilentlyContinue)) {
  $nodeVer = (node -v).TrimStart('v')
  $nodeMajor = [int]($nodeVer.Split('.')[0])
  if ($nodeMajor -lt 20) {
    Warn "Node.js v$nodeVer is older than recommended v20+. Upgrading via winget..."
    if (Get-Command winget -ErrorAction SilentlyContinue) {
      winget upgrade --id OpenJS.NodeJS.LTS -e --accept-package-agreements --accept-source-agreements
      Refresh-EnvPath
    }
  }
}

if ($Runtime) {
  Install-OptionalRuntime $Runtime
} elseif (-not $DryRun) {
  Write-Host "`n  Choose execution runtime:" -ForegroundColor White
  Write-Host "    1) Built-in Root Sandbox  (Recommended — instant, zero Docker, all 7,222 labs)" -ForegroundColor Green
  Write-Host "    2) + Docker Desktop       (Optional real Ubuntu 24.04 container)"
  Write-Host "    3) + Rancher Desktop      (Optional open-source container engine)"
  Write-Host "    4) + Podman Desktop       (Optional daemonless container engine)"
  $pick = Read-Host "  Select [1-4] (default 1)"
  switch ($pick) {
    "2" { Install-OptionalRuntime "docker" }
    "3" { Install-OptionalRuntime "rancher" }
    "4" { Install-OptionalRuntime "podman" }
    default { Install-OptionalRuntime "sandbox" }
  }
}

Step "Installing linux-forge ($Ref) into $InstallDir"
if (Test-Path (Join-Path $InstallDir ".git")) {
  Invoke-Step "Update existing clone" {
    git -C $InstallDir fetch --tags origin
    git -C $InstallDir checkout -q $Ref 2>$null
    if ($LASTEXITCODE -ne 0) { git -C $InstallDir checkout -q main }
    git -C $InstallDir pull --ff-only origin $Ref 2>$null
  }
  Ok "Updated existing installation"
} elseif ((Test-Path ".\lf") -and (Test-Path ".\banks")) {
  if ((Get-Location).Path -ne $InstallDir) {
    Invoke-Step "Copy local checkout to $InstallDir" {
      New-Item -ItemType Directory -Force -Path $InstallDir | Out-Null
      Copy-Item -Recurse -Force ".\*" $InstallDir
    }
  }
  Ok "Installed from local checkout"
} else {
  Invoke-Step "git clone $RepoUrl" {
    git clone --depth 1 --branch $Ref $RepoUrl $InstallDir 2>$null
    if ($LASTEXITCODE -ne 0) { git clone --depth 1 $RepoUrl $InstallDir }
  }
  Ok "Cloned repository"
}

if (-not $DryRun) {
  Push-Location $InstallDir
  try {
    if ((Get-Command python -ErrorAction SilentlyContinue) -and (Test-Path "scripts\validate_all_labs.py")) {
      Step "Validating all 7,222 labs & uniqueness"
      python scripts\validate_all_labs.py
    }
    Step "Building lf-server.exe (zero external Go deps) & React + xterm.js UI"
    New-Item -ItemType Directory -Force -Path "bin" | Out-Null
    go build -o bin\lf-server.exe .\cmd\lf-server
    Push-Location web
    try {
      npm install --no-audit --no-fund
      npm run build
    } finally { Pop-Location }
    Ok "Built bin\lf-server.exe and web\dist"
  } finally { Pop-Location }
}

# Create native Windows CLI shim: linux-forge.cmd
$shimPath = Join-Path $BinDir "linux-forge.cmd"
Invoke-Step "Write CLI shim $shimPath" {
  if (-not (Test-Path $BinDir)) { New-Item -ItemType Directory -Path $BinDir -Force | Out-Null }
  $shimContent = @"
@echo off
setlocal
set "LF_HOME=$InstallDir"
cd /d "%LF_HOME%"
if "%~1"=="up" (
  start "" http://localhost:8091
  bin\lf-server.exe -addr :8091
  exit /b %ERRORLEVEL%
)
if "%~1"=="dev" (
  bin\lf-server.exe -addr :8091
  exit /b %ERRORLEVEL%
)
if "%~1"=="validate" (
  python scripts\validate_all_labs.py
  exit /b %ERRORLEVEL%
)
if "%~1"=="test" (
  go test ./...
  exit /b %ERRORLEVEL%
)
if "%~1"=="build" (
  go build -o bin\lf-server.exe .\cmd\lf-server && pushd web && npm run build && popd
  exit /b %ERRORLEVEL%
)
if "%~1"=="docker-up" (
  docker compose -f deploy\linux\compose.yaml up -d --build
  exit /b %ERRORLEVEL%
)
if "%~1"=="docker-down" (
  docker compose -f deploy\linux\compose.yaml down --remove-orphans
  exit /b %ERRORLEVEL%
)
if "%~1"=="reset-state" (
  if exist .data rmdir /s /q .data
  echo Cleared .data state
  exit /b 0
)
if "%~1"=="uninstall" (
  powershell -NoProfile -ExecutionPolicy Bypass -File "%LF_HOME%\scripts\uninstall.ps1" %2 %3
  exit /b %ERRORLEVEL%
)
if "%~1"=="doctor" (
  echo linux-forge preflight (Windows)
  go version 2>nul || echo go     : MISSING
  node -v 2>nul || echo node   : MISSING
  python --version 2>nul || echo python : optional
  docker version --format "docker : {{.Server.Version}}" 2>nul || echo docker : optional (built-in sandbox ready!)
  exit /b 0
)
echo usage: linux-forge {doctor^|validate^|test^|build^|up^|dev^|docker-up^|docker-down^|reset-state^|uninstall [-DryRun] [-RemoveRuntime]}
exit /b 1
"@
  Set-Content -Path $shimPath -Value $shimContent -Encoding ASCII
}
Ok "Created CLI shim: $shimPath"

# Add $BinDir to User PATH if missing
$userPath = [System.Environment]::GetEnvironmentVariable("Path", "User")
if (-not $userPath) { $userPath = "" }
if ($userPath -notlike "*$BinDir*") {
  Invoke-Step "Add $BinDir to User PATH" {
    $newPath = if ($userPath.TrimEnd(';')) { "$($userPath.TrimEnd(';'));$BinDir" } else { $BinDir }
    [System.Environment]::SetEnvironmentVariable("Path", $newPath, "User")
    $env:Path = "$env:Path;$BinDir"
  }
  Ok "Added $BinDir to User PATH"
}

if ($AutoUp -and -not $DryRun) {
  Step "Auto-starting linux-forge (-AutoUp) at http://localhost:8091"
  Start-Process "http://localhost:8091"
  Push-Location $InstallDir
  & ".\bin\lf-server.exe" -addr :8091
  Pop-Location
  exit 0
}

Write-Host "`nInstallation complete!" -ForegroundColor Green
Write-Host "`n  Run now:" -ForegroundColor White
Write-Host "    linux-forge doctor" -ForegroundColor Cyan
Write-Host "    linux-forge validate" -ForegroundColor Cyan
Write-Host "    linux-forge up" -ForegroundColor Cyan
Write-Host "    http://localhost:8091`n" -ForegroundColor White
Write-Host "  (Open a new PowerShell window if 'linux-forge' isn't on PATH yet.)" -ForegroundColor DarkGray
