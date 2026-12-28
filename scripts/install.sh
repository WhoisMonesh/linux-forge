#!/usr/bin/env bash
set -euo pipefail

# Wrap entire script in main() so bash parses the whole file before running,
# preventing child commands (brew, git, go, npm, orbctl) from eating stdin under `curl | bash`.
main() {
  REPO_URL="${LINUX_FORGE_REPO:-https://github.com/WhoisMonesh/linux-forge.git}"
  INSTALL_DIR="${LINUX_FORGE_HOME:-$HOME/.linux-forge}"
  BIN_DIR="${LINUX_FORGE_BIN:-$HOME/.local/bin}"
  REF="${LINUX_FORGE_REF:-main}"
  AUTO_UP="${LINUX_FORGE_AUTO_UP:-0}"
  RUNTIME="${LINUX_FORGE_RUNTIME:-}"
  UNINSTALL=0
  REMOVE_RUNTIME=0
  DRY_RUN=0

  for arg in "$@"; do
    case "$arg" in
      --auto-up) AUTO_UP=1 ;;
      --dry-run) DRY_RUN=1 ;;
      --uninstall) UNINSTALL=1 ;;
      --remove-runtime) REMOVE_RUNTIME=1 ;;
      --runtime=*) RUNTIME="${arg#--runtime=}" ;;
      --ref=*) REF="${arg#--ref=}" ;;
      --help|-h)
        cat <<'USAGE'
usage: install.sh [options]
  --runtime=sandbox|orbstack|docker|podman|apple-container|skip   Runtime mode (default: sandbox, zero Docker needed)
  --auto-up                                                Build & start linux-forge immediately after install
  --ref=<branch|tag>                                       Git ref/tag to install (default: main)
  --dry-run                                                Preview actions without modifying the system
  --uninstall                                              Remove linux-forge cleanly
  --remove-runtime                                         With --uninstall, also remove OrbStack/Docker/Apple container
USAGE
        exit 0
        ;;
    esac
  done

  GREEN='\033[32m'
  CYAN='\033[36m'
  YELLOW='\033[33m'
  RED='\033[31m'
  BOLD='\033[1m'
  RESET='\033[0m'

  print_banner() {
    printf "%b" "${GREEN}"
    cat <<'ART'
  _ _                        __                      
 | (_)_ __  _   ___  __     / _| ___  _ __ __ _  ___ 
 | | | '_ \| | | \ \/ /____| |_ / _ \| '__/ _` |/ _ \
 | | | | | | |_| |>  <_____|  _| (_) | | | (_| |  __/
 |_|_|_| |_|\__,_/_/\_\    |_|  \___/|_|  \__, |\___|
                                          |___/      
ART
    printf "%b" "${RESET}"
    printf "  %bAutomated Installer%b  |  7,222 Unique Labs · 30 Tracks · 7 Roadmaps\n" "${BOLD}" "${RESET}"
    printf "  %s\n\n" "https://github.com/WhoisMonesh/linux-forge"
  }

  run() {
    if [ "$DRY_RUN" -eq 1 ]; then
      printf "  %b[dry-run]%b %s\n" "${YELLOW}" "${RESET}" "$*"
    else
      "$@"
    fi
  }

  step() { printf "%b==>%b %b%s%b\n" "${CYAN}" "${RESET}" "${BOLD}" "$1" "${RESET}"; }
  ok()   { printf "  %b✓%b %s\n" "${GREEN}" "${RESET}" "$1"; }
  warn() { printf "  %b!%b %s\n" "${YELLOW}" "${RESET}" "$1"; }
  fail() { printf "  %b✗%b %s\n" "${RED}" "${RESET}" "$1" >&2; exit 1; }

  ensure_brew() {
    if command -v brew >/dev/null 2>&1; then
      return 0
    fi
    step "Installing Homebrew..."
    run /bin/bash -c 'NONINTERACTIVE=1 /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"' </dev/null
    for b in /opt/homebrew/bin /usr/local/bin; do
      [ -x "$b/brew" ] && export PATH="$b:$PATH"
    done
  }

  ver_ge() {
    # Returns 0 if version $1 >= $2 (numeric dot comparison, e.g. 1.27.5 >= 1.24)
    python3 -c 'import sys
def p(v): return [int(x) for x in v.split(".")[:3] if x.isdigit()]
sys.exit(0 if p(sys.argv[1]) >= p(sys.argv[2]) else 1)' "$1" "$2" 2>/dev/null || return 0
  }

  install_pkg() {
    local pkg="$1"
    if [ "$OS" = "Darwin" ]; then
      ensure_brew
      step "Installing ${pkg} via Homebrew..."
      run brew install "$pkg" </dev/null
    elif command -v apt-get >/dev/null 2>&1; then
      step "Installing ${pkg} via apt-get..."
      run sudo apt-get update -qq && run sudo apt-get install -y "$pkg" </dev/null
    elif command -v dnf >/dev/null 2>&1; then
      step "Installing ${pkg} via dnf..."
      run sudo dnf install -y "$pkg" </dev/null
    elif command -v yum >/dev/null 2>&1; then
      step "Installing ${pkg} via yum..."
      run sudo yum install -y "$pkg" </dev/null
    elif command -v pacman >/dev/null 2>&1; then
      step "Installing ${pkg} via pacman..."
      run sudo pacman -Sy --noconfirm "$pkg" </dev/null
    elif command -v zypper >/dev/null 2>&1; then
      step "Installing ${pkg} via zypper..."
      run sudo zypper --non-interactive install "$pkg" </dev/null
    else
      fail "Missing required tool '${pkg}'. Please install it and re-run."
    fi
  }

  ensure_go() {
    local min_go="1.24"
    if command -v go >/dev/null 2>&1; then
      local gv
      gv="$(go version | awk '{print $3}' | sed 's/^go//')"
      if ver_ge "$gv" "$min_go"; then
        ok "go ${gv} (requires >= ${min_go})"
        return 0
      fi
      warn "go ${gv} is older than required >= ${min_go}; upgrading..."
    fi
    if [ "$OS" = "Darwin" ]; then
      ensure_brew
      run brew install go </dev/null || run brew upgrade go </dev/null
    elif [ "$OS" = "Linux" ]; then
      local garch="amd64"
      case "$ARCH" in aarch64|arm64) garch="arm64" ;; esac
      step "Installing Go 1.24.2 (${garch}) to /usr/local/go..."
      run sh -c "curl -fsSL https://go.dev/dl/go1.24.2.linux-${garch}.tar.gz | sudo tar -C /usr/local -xz" </dev/null
      export PATH="/usr/local/go/bin:$PATH"
    fi
    if [ "$DRY_RUN" -eq 0 ] && command -v go >/dev/null 2>&1; then
      ok "go ready: $(go version)"
    fi
  }

  ensure_node() {
    local min_node="20"
    if command -v node >/dev/null 2>&1 && command -v npm >/dev/null 2>&1; then
      local nv
      nv="$(node -v | sed 's/^v//')"
      local nmajor="${nv%%.*}"
      if [ "${nmajor:-0}" -ge "$min_node" ] 2>/dev/null; then
        ok "node v${nv} + npm $(npm -v) (requires >= v${min_node})"
        return 0
      fi
      warn "node v${nv} is older than required >= v${min_node}; upgrading..."
    fi
    if [ "$OS" = "Darwin" ]; then
      ensure_brew
      run brew install node </dev/null || run brew upgrade node </dev/null
    elif command -v apt-get >/dev/null 2>&1; then
      step "Installing Node.js 22 LTS via NodeSource..."
      run sh -c "curl -fsSL https://deb.nodesource.com/setup_22.x | sudo -E bash - && sudo apt-get install -y nodejs" </dev/null
    else
      install_pkg nodejs
      command -v npm >/dev/null 2>&1 || install_pkg npm
    fi
    if [ "$DRY_RUN" -eq 0 ] && command -v node >/dev/null 2>&1; then
      ok "node ready: $(node -v) (npm $(npm -v))"
    fi
  }

  wait_for_docker() {
    local tries="${1:-45}"
    for _ in $(seq 1 "$tries"); do
      if [ -S /var/run/docker.sock ] || [ -S "$HOME/.docker/run/docker.sock" ] || [ -S "$HOME/.orbstack/run/docker.sock" ]; then
        docker info >/dev/null 2>&1 && return 0
      fi
      sleep 2
    done
    return 1
  }

  install_optional_runtime() {
    local choice="$1"
    case "$choice" in
      sandbox|skip|"")
        ok "Using built-in isolated Root Linux Sandbox (zero Docker required)"
        ;;
      orbstack)
        [ "$OS" = "Darwin" ] || fail "OrbStack is macOS-only. Use --runtime=docker on Linux."
        ensure_brew
        step "Installing OrbStack (optional real Ubuntu 24.04 container profile)..."
        run brew install --cask orbstack </dev/null
        export PATH="$HOME/.orbstack/bin:$PATH"
        run orbctl start >/dev/null 2>&1 </dev/null || open -a OrbStack >/dev/null 2>&1 || true
        if [ "$DRY_RUN" -eq 0 ] && wait_for_docker 45; then
          ok "OrbStack & Docker engine ready"
        else
          warn "OrbStack setup continuing in background; built-in sandbox still works immediately."
        fi
        ;;
      docker)
        if [ "$OS" = "Darwin" ]; then
          ensure_brew
          step "Installing Docker Desktop (optional real Linux container profile)..."
          run brew install --cask docker-desktop </dev/null || run brew install --cask docker </dev/null
          open -a Docker >/dev/null 2>&1 || true
          if [ "$DRY_RUN" -eq 0 ] && wait_for_docker 60; then
            ok "Docker Desktop engine ready"
          else
            warn "Finish Docker Desktop first-run setup; built-in sandbox still works immediately."
          fi
        elif [ "$OS" = "Linux" ]; then
          step "Installing Docker Engine via get.docker.com..."
          run sh -c "curl -fsSL https://get.docker.com | sh" </dev/null
          ok "Docker Engine installed"
        fi
        ;;
      apple-container)
        [ "$OS" = "Darwin" ] && [ "$ARCH" = "arm64" ] || fail "Apple container requires macOS Apple Silicon (arm64)."
        ensure_brew
        step "Installing Apple container CLI..."
        run brew install container </dev/null
        step "Configuring recommended kernel & starting Apple container service..."
        run container system kernel set --recommended </dev/null >/dev/null 2>&1 || true
        run container system start --disable-kernel-install </dev/null >/dev/null 2>&1 \
          || run container system start </dev/null >/dev/null 2>&1 || true
        ok "Apple container ready ($(container --version 2>/dev/null || echo 'ok'))"
        ;;
      podman)
        if [ "$OS" = "Darwin" ]; then
          ensure_brew
          step "Installing Podman Desktop (optional daemonless Linux container profile)..."
          run brew install --cask podman-desktop </dev/null || run brew install podman </dev/null
          ok "Podman installed"
        else
          install_pkg podman
          ok "Podman installed"
        fi
        ;;
      *)
        fail "Unknown --runtime value: $choice (expected: sandbox, orbstack, docker, podman, apple-container, skip)"
        ;;
    esac
  }

  print_banner

  if [ "$UNINSTALL" -eq 1 ]; then
    if [ "$REMOVE_RUNTIME" -eq 1 ]; then
      exec bash "$INSTALL_DIR/scripts/uninstall.sh" --remove-runtime
    else
      exec bash "$INSTALL_DIR/scripts/uninstall.sh"
    fi
  fi

  for p in "$HOME/.orbstack/bin" "/opt/homebrew/bin" "/usr/local/bin" "$BIN_DIR"; do
    if [ -d "$p" ]; then
      case ":$PATH:" in
        *":$p:"*) ;;
        *) export PATH="$p:$PATH" ;;
      esac
    fi
  done

  OS="$(uname -s)"
  ARCH="$(uname -m)"
  RAM_GB="?"
  if [ "$OS" = "Darwin" ]; then
    BYTES=$(sysctl -n hw.memsize 2>/dev/null || echo 0)
    [ "$BYTES" -gt 0 ] && RAM_GB=$((BYTES / 1024 / 1024 / 1024))
  elif [ -r /proc/meminfo ]; then
    KB=$(awk '/MemTotal:/ {print $2}' /proc/meminfo)
    [ "${KB:-0}" -gt 0 ] && RAM_GB=$((KB / 1024 / 1024))
  fi

  step "Detected system: ${OS} (${ARCH}, ~${RAM_GB} GB RAM)"

  step "Checking prerequisites"
  command -v curl >/dev/null 2>&1 || install_pkg curl
  ok "curl ready"
  if [ "$OS" = "Darwin" ] && ! xcode-select -p >/dev/null 2>&1; then
    warn "Xcode Command Line Tools missing — triggering install..."
    run xcode-select --install </dev/null || true
  fi
  command -v git >/dev/null 2>&1 || install_pkg git
  ok "git ready: $(git --version)"
  command -v python3 >/dev/null 2>&1 || install_pkg python3
  if [ "$DRY_RUN" -eq 0 ] && command -v python3 >/dev/null 2>&1; then
    ok "python3 ready: $(python3 --version)"
  fi
  ensure_go
  ensure_node

  if [ -n "$RUNTIME" ]; then
    install_optional_runtime "$RUNTIME"
  elif [ "$DRY_RUN" -eq 0 ] && [ -r /dev/tty ]; then
    echo ""
    printf "  %bChoose execution runtime:%b\n" "${BOLD}" "${RESET}"
    printf "    1) Built-in Root Sandbox  %b(Recommended — instant, zero Docker, all 7,222 labs)%b\n" "${GREEN}" "${RESET}"
    if [ "$OS" = "Darwin" ]; then
      printf "    2) + OrbStack             (Optional real Ubuntu 24.04 container)\n"
      printf "    3) + Docker Desktop       (Optional real Ubuntu 24.04 container)\n"
      printf "    4) + Podman Desktop       (Optional daemonless Linux container)\n"
      if [ "$ARCH" = "arm64" ]; then
        printf "    5) + Apple container CLI  (macOS 26+ native micro-VM)\n"
      fi
    else
      printf "    2) + Docker Engine        (Optional real Ubuntu 24.04 container)\n"
      printf "    3) + Podman               (Optional daemonless Linux container)\n"
    fi
    printf "  Select [1-5] (default 1): "
    read -r pick </dev/tty || pick="1"
    case "${pick:-1}" in
      2) if [ "$OS" = "Darwin" ]; then install_optional_runtime "orbstack"; else install_optional_runtime "docker"; fi ;;
      3) if [ "$OS" = "Darwin" ]; then install_optional_runtime "docker"; else install_optional_runtime "podman"; fi ;;
      4) install_optional_runtime "podman" ;;
      5) install_optional_runtime "apple-container" ;;
      *) install_optional_runtime "sandbox" ;;
    esac
  else
    ok "Using built-in isolated Root Linux Sandbox (zero Docker required)"
  fi

  # Clone or update linux-forge (or install from local checkout when present)
  step "Installing linux-forge (${REF}) into ${INSTALL_DIR}"
  if [ -d "$INSTALL_DIR/.git" ]; then
    run git -C "$INSTALL_DIR" fetch --tags origin </dev/null
    run git -C "$INSTALL_DIR" checkout -q "$REF" 2>/dev/null || run git -C "$INSTALL_DIR" checkout -q main
    run git -C "$INSTALL_DIR" pull --ff-only origin "$REF" 2>/dev/null || true
    ok "Updated existing installation"
  elif [ -f "$(pwd)/lf" ] && [ -d "$(pwd)/banks" ]; then
    if [ "$(pwd)" != "$INSTALL_DIR" ]; then
      run mkdir -p "$INSTALL_DIR"
      run cp -R "$(pwd)/." "$INSTALL_DIR/"
    fi
    ok "Installed from local checkout"
  else
    run git clone --depth 1 --branch "$REF" "$REPO_URL" "$INSTALL_DIR" </dev/null 2>/dev/null \
      || run git clone --depth 1 "$REPO_URL" "$INSTALL_DIR" </dev/null
    ok "Cloned repository"
  fi

  if [ "$DRY_RUN" -eq 0 ]; then
    chmod +x "$INSTALL_DIR/lf" "$INSTALL_DIR/scripts/"*.sh 2>/dev/null || true
    if command -v python3 >/dev/null 2>&1; then
      step "Validating all 7,222 labs & uniqueness"
      (cd "$INSTALL_DIR" && ./lf validate)
    fi
    step "Building Go backend & React + xterm.js UI"
    (cd "$INSTALL_DIR" && mkdir -p bin && go build -o bin/lf-server ./cmd/lf-server && (cd web && npm install --no-audit --no-fund && npm run build))
    ok "Built bin/lf-server and web/dist"
  fi

  run mkdir -p "$BIN_DIR"
  run ln -sf "$INSTALL_DIR/lf" "$BIN_DIR/linux-forge"
  ok "Linked ${BIN_DIR}/linux-forge -> ${INSTALL_DIR}/lf"

  # Persist PATH in shell profile
  PROFILE_FILE="$HOME/.bashrc"
  if [ "$OS" = "Darwin" ] || [ "$(basename "${SHELL:-}")" = "zsh" ]; then
    PROFILE_FILE="$HOME/.zprofile"
  fi
  if ! grep -Fq "$BIN_DIR" "$PROFILE_FILE" 2>/dev/null; then
    if [ "$DRY_RUN" -eq 1 ]; then
      printf "  %b[dry-run]%b add %s to %s\n" "${YELLOW}" "${RESET}" "$BIN_DIR" "$PROFILE_FILE"
    else
      {
        echo ""
        echo "# linux-forge CLI"
        echo "export PATH=\"$BIN_DIR:\$PATH\""
      } >> "$PROFILE_FILE"
      ok "Added ${BIN_DIR} to ${PROFILE_FILE}"
    fi
  fi

  if [ "$AUTO_UP" -eq 1 ] && [ "$DRY_RUN" -eq 0 ]; then
    step "Auto-starting linux-forge (--auto-up) at http://localhost:8091"
    if [ "$OS" = "Darwin" ]; then
      (sleep 2 && open "http://localhost:8091") >/dev/null 2>&1 &
    elif command -v xdg-open >/dev/null 2>&1; then
      (sleep 2 && xdg-open "http://localhost:8091") >/dev/null 2>&1 &
    fi
    exec "$BIN_DIR/linux-forge" up
  fi

  printf "\n%bInstallation complete!%b\n\n" "${GREEN}${BOLD}" "${RESET}"
  printf "  Run now:\n"
  printf "    %blinux-forge doctor%b\n" "${CYAN}" "${RESET}"
  printf "    %blinux-forge validate%b\n" "${CYAN}" "${RESET}"
  printf "    %blinux-forge up%b                   (built-in root sandbox)\n" "${CYAN}" "${RESET}"
  printf "    %blinux-forge up --profile=docker%b  (real container node, auto-detects runtime)\n" "${CYAN}" "${RESET}"
  printf "    %bhttp://localhost:8091%b\n\n" "${BOLD}" "${RESET}"
  printf "  Uninstall: curl -fsSL https://raw.githubusercontent.com/WhoisMonesh/linux-forge/main/scripts/uninstall.sh | bash -s -- --remove-runtime\n"
  printf "  (Open a new terminal tab if 'linux-forge' isn't on PATH yet.)\n"
}

main "$@"
