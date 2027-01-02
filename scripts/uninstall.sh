#!/usr/bin/env bash
set -euo pipefail

main() {
  INSTALL_DIR="${LINUX_FORGE_HOME:-$HOME/.linux-forge}"
  BIN_DIR="${LINUX_FORGE_BIN:-$HOME/.local/bin}"
  DRY_RUN=0
  REMOVE_RUNTIME=0
  MODE_SET=0

  for arg in "$@"; do
    case "$arg" in
      --dry-run) DRY_RUN=1 ;;
      --remove-runtime) REMOVE_RUNTIME=1; MODE_SET=1 ;;
      --keep-runtime|--keep-data) REMOVE_RUNTIME=0; MODE_SET=1 ;;
      --remove-all) REMOVE_RUNTIME=1; MODE_SET=1 ;;
      --help|-h)
        echo "usage: uninstall.sh [--dry-run] [--keep-runtime|--remove-runtime]"
        echo "  pipe usage: curl -fsSL https://raw.githubusercontent.com/WhoisMonesh/linux-forge/main/scripts/uninstall.sh | bash -s -- --remove-runtime"
        exit 0
        ;;
    esac
  done

  for p in "$HOME/.orbstack/bin" "/opt/homebrew/bin" "/usr/local/bin"; do
    if [ -d "$p" ]; then
      case ":$PATH:" in
        *":$p:"*) ;;
        *) export PATH="$p:$PATH" ;;
      esac
    fi
  done

  GREEN='\033[32m'
  CYAN='\033[36m'
  YELLOW='\033[33m'
  BOLD='\033[1m'
  RESET='\033[0m'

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
  printf "  %bComplete Cleanup / Uninstaller%b  |  macOS & Linux\n\n" "${BOLD}" "${RESET}"

  run() {
    if [ "$DRY_RUN" -eq 1 ]; then
      printf "  %b[dry-run]%b %s\n" "${YELLOW}" "${RESET}" "$*"
    else
      "$@"
    fi
  }

  step() { printf "%b==>%b %b%s%b\n" "${CYAN}" "${RESET}" "${BOLD}" "$1" "${RESET}"; }
  ok()   { printf "  %b✓%b %s\n" "${GREEN}" "${RESET}" "$1"; }

  if [ "$DRY_RUN" -eq 0 ] && [ "$MODE_SET" -eq 0 ] && [ -r /dev/tty ]; then
    printf "  %bChoose cleanup mode:%b\n" "${BOLD}" "${RESET}"
    printf "    1) Remove linux-forge & keep runtimes  %b(Recommended — backs up history.json, keeps Docker/OrbStack/Podman)%b\n" "${GREEN}" "${RESET}"
    printf "    2) Remove EVERYTHING                   (Deletes .data/, ALL linux-forge containers/volumes/networks/images & uninstalls runtimes)\n"
    printf "  Select [1-2] (default 1): "
    read -r pick </dev/tty || pick="1"
    case "${pick:-1}" in
      2) REMOVE_RUNTIME=1 ;;
      *) REMOVE_RUNTIME=0 ;;
    esac
    echo ""
  fi

  # 1. Stop running lf-server
  step "Stopping running linux-forge processes"
  if [ "$DRY_RUN" -eq 1 ]; then
    printf "  %b[dry-run]%b pkill -f bin/lf-server || true\n" "${YELLOW}" "${RESET}"
  else
    pkill -f "bin/lf-server" 2>/dev/null || true
  fi
  ok "Server stopped"

  # 2. Clean ALL linux-forge Docker resources (compose stacks, containers, volumes, networks, images)
  if command -v docker >/dev/null 2>&1 && docker info >/dev/null 2>&1; then
    COMPOSE_CMD=""
    if docker compose version >/dev/null 2>&1; then
      COMPOSE_CMD="docker compose"
    elif command -v docker-compose >/dev/null 2>&1; then
      COMPOSE_CMD="docker-compose"
    fi
    step "Removing linux-forge Docker containers, volumes, networks & images"
    for cfg in \
      "$INSTALL_DIR/deploy/linux/compose.yaml" \
      "$INSTALL_DIR/deploy/k3s/compose.yaml" \
      "$INSTALL_DIR/deploy/topology/docker-compose.yml"; do
      if [ -f "$cfg" ] && [ -n "$COMPOSE_CMD" ]; then
        run $COMPOSE_CMD -f "$cfg" down -v --remove-orphans </dev/null || true
      fi
    done
    # Remove linux-forge://update OS protocol handler if registered
    [ -d "$HOME/Applications/linux-forge Updater.app" ] && run rm -rf "$HOME/Applications/linux-forge Updater.app" || true
    [ -f "$HOME/.local/share/applications/linux-forge-updater.desktop" ] && run rm -f "$HOME/.local/share/applications/linux-forge-updater.desktop" || true
    [ -f "$HOME/.local/share/linux-forge-open-updater.sh" ] && run rm -f "$HOME/.local/share/linux-forge-open-updater.sh" || true
    if [ "$DRY_RUN" -eq 1 ]; then
      printf "  %b[dry-run]%b docker rm -f / volume rm / network rm / rmi for label=com.linux-forge.managed=true and name=linux-forge*\n" "${YELLOW}" "${RESET}"
    else
      for cid in $(docker ps -aq --filter "label=com.linux-forge.managed=true" --filter "name=linux-forge" 2>/dev/null || true); do
        docker rm -f "$cid" >/dev/null 2>&1 || true
      done
      for cid in $(docker ps -aq --filter "name=linux-forge" 2>/dev/null || true); do
        docker rm -f "$cid" >/dev/null 2>&1 || true
      done
      for vid in $(docker volume ls -q --filter "label=com.linux-forge.managed=true" 2>/dev/null || true); do
        docker volume rm -f "$vid" >/dev/null 2>&1 || true
      done
      docker volume rm -f linux-forge-workspace >/dev/null 2>&1 || true
      for nid in $(docker network ls -q --filter "label=com.linux-forge.managed=true" 2>/dev/null || true); do
        docker network rm "$nid" >/dev/null 2>&1 || true
      done
      docker network rm linux-forge-net >/dev/null 2>&1 || true
      for img in $(docker images -q "linux-forge/*" 2>/dev/null || true); do
        docker rmi -f "$img" >/dev/null 2>&1 || true
      done
      for img in $(docker images -q --filter "label=com.linux-forge.managed=true" 2>/dev/null || true); do
        docker rmi -f "$img" >/dev/null 2>&1 || true
      done
    fi
    ok "Docker resources cleaned"
  fi

  # 3. Clean ALL linux-forge Podman resources
  if command -v podman >/dev/null 2>&1 && podman info >/dev/null 2>&1; then
    step "Removing linux-forge Podman containers, volumes, networks & images"
    if [ -f "$INSTALL_DIR/deploy/linux/compose.yaml" ]; then
      run podman compose -f "$INSTALL_DIR/deploy/linux/compose.yaml" down -v --remove-orphans </dev/null 2>/dev/null || true
    fi
    if [ -f "$INSTALL_DIR/deploy/k3s/compose.yaml" ]; then
      run podman compose -f "$INSTALL_DIR/deploy/k3s/compose.yaml" down -v --remove-orphans </dev/null 2>/dev/null || true
    fi
    if [ "$DRY_RUN" -eq 1 ]; then
      printf "  %b[dry-run]%b podman rm -f / volume rm / network rm / rmi for linux-forge*\n" "${YELLOW}" "${RESET}"
    else
      for cid in $(podman ps -aq --filter "label=com.linux-forge.managed=true" 2>/dev/null || true); do
        podman rm -f "$cid" >/dev/null 2>&1 || true
      done
      for cid in $(podman ps -aq --filter "name=linux-forge" 2>/dev/null || true); do
        podman rm -f "$cid" >/dev/null 2>&1 || true
      done
      for vid in $(podman volume ls -q --filter "label=com.linux-forge.managed=true" 2>/dev/null || true); do
        podman volume rm -f "$vid" >/dev/null 2>&1 || true
      done
      podman volume rm -f linux-forge-workspace >/dev/null 2>&1 || true
      for nid in $(podman network ls -q --filter "label=com.linux-forge.managed=true" 2>/dev/null || true); do
        podman network rm "$nid" >/dev/null 2>&1 || true
      done
      podman network rm linux-forge-net >/dev/null 2>&1 || true
      for img in $(podman images -q "linux-forge/*" 2>/dev/null || true); do
        podman rmi -f "$img" >/dev/null 2>&1 || true
      done
    fi
    ok "Podman resources cleaned"
  fi

  # 4. Clean Apple `container` CLI resources (macOS 26+)
  if command -v container >/dev/null 2>&1; then
    step "Removing linux-forge Apple container resources"
    if [ "$DRY_RUN" -eq 1 ]; then
      printf "  %b[dry-run]%b container rm -f linux-forge* && container image rm linux-forge/lab-node:latest\n" "${YELLOW}" "${RESET}"
    else
      for cid in $(container ls -a --format '{{.ID}} {{.Name}}' 2>/dev/null | awk '/linux-forge/ {print $1}' || true); do
        container stop "$cid" >/dev/null 2>&1 || true
        container rm -f "$cid" >/dev/null 2>&1 || true
      done
      container image rm linux-forge/lab-node:latest >/dev/null 2>&1 || true
    fi
    ok "Apple container resources cleaned"
  fi

  # 5. Backup history if keeping data
  if [ "$REMOVE_RUNTIME" -eq 0 ] && [ -f "$INSTALL_DIR/.data/history.json" ]; then
    BACKUP="$HOME/linux-forge-history-backup.json"
    step "Backing up attempt history"
    run cp "$INSTALL_DIR/.data/history.json" "$BACKUP"
    ok "Saved backup to ${BACKUP}"
  fi

  # 6. Remove Homebrew formula if present
  if command -v brew >/dev/null 2>&1; then
    if brew list --formula linux-forge >/dev/null 2>&1; then
      step "Uninstalling Homebrew package"
      run brew uninstall linux-forge </dev/null || true
      ok "Removed Homebrew linux-forge"
    fi
  fi

  # 7. Remove CLI symlink & install directory (includes .data/)
  step "Removing local installation files"
  if [ -e "$BIN_DIR/linux-forge" ] || [ -L "$BIN_DIR/linux-forge" ]; then
    run rm -f "$BIN_DIR/linux-forge"
    ok "Removed ${BIN_DIR}/linux-forge"
  fi
  if [ -d "$INSTALL_DIR" ]; then
    run rm -rf "$INSTALL_DIR"
    ok "Removed ${INSTALL_DIR}"
  fi

  # 8. Clean PATH entry added by install.sh
  for rc in "$HOME/.zprofile" "$HOME/.bashrc"; do
    if [ -f "$rc" ] && grep -Fq "# linux-forge CLI" "$rc"; then
      step "Cleaning PATH entry from ${rc}"
      if [ "$DRY_RUN" -eq 1 ]; then
        printf "  %b[dry-run]%b remove linux-forge PATH block from %s\n" "${YELLOW}" "${RESET}" "$rc"
      else
        python3 - "$rc" "$BIN_DIR" <<'PY' 2>/dev/null || true
import sys
from pathlib import Path
p, bindir = Path(sys.argv[1]), sys.argv[2]
lines = p.read_text().splitlines()
out, skip_next = [], False
for ln in lines:
    if ln.strip() == "# linux-forge CLI":
        skip_next = True
        continue
    if skip_next and bindir in ln and "PATH=" in ln:
        skip_next = False
        continue
    skip_next = False
    out.append(ln)
p.write_text("\n".join(out).rstrip() + "\n")
PY
        ok "Cleaned ${rc}"
      fi
    fi
  done

  # 9. Optional: remove OrbStack / Docker Desktop / Podman / Apple container (--remove-runtime)
  if [ "$REMOVE_RUNTIME" -eq 1 ]; then
    step "Removing optional container runtimes (--remove-runtime)"
    if command -v orbctl >/dev/null 2>&1; then
      run orbctl stop </dev/null || true
    fi
    if command -v brew >/dev/null 2>&1; then
      brew list --cask orbstack >/dev/null 2>&1 && run brew uninstall --cask orbstack </dev/null || true
      brew list --cask docker-desktop >/dev/null 2>&1 && run brew uninstall --cask docker-desktop </dev/null || true
      brew list --cask docker >/dev/null 2>&1 && run brew uninstall --cask docker </dev/null || true
      brew list --cask podman-desktop >/dev/null 2>&1 && run brew uninstall --cask podman-desktop </dev/null || true
      brew list --formula podman >/dev/null 2>&1 && run brew uninstall podman </dev/null || true
      brew list --formula container >/dev/null 2>&1 && run brew uninstall container </dev/null || true
    fi
    [ -d "/Applications/OrbStack.app" ] && run rm -rf "/Applications/OrbStack.app" || true
    [ -d "/Applications/Docker.app" ] && run rm -rf "/Applications/Docker.app" || true
    [ -d "/Applications/Podman Desktop.app" ] && run rm -rf "/Applications/Podman Desktop.app" || true
    [ -d "$HOME/.orbstack" ] && run rm -rf "$HOME/.orbstack" || true
    [ -d "$HOME/.docker" ] && run rm -rf "$HOME/.docker" || true
    ok "Container runtimes cleaned"
  fi

  if [ "$DRY_RUN" -eq 1 ]; then
    printf "\n%bDry run complete — nothing was deleted.%b\n" "${YELLOW}${BOLD}" "${RESET}"
  else
    printf "\n%blinux-forge has been completely removed from your system.%b\n" "${GREEN}${BOLD}" "${RESET}"
    if [ "$REMOVE_RUNTIME" -eq 0 ]; then
      printf "  (Optional container runtimes were kept. Re-run with: bash -s -- --remove-runtime)\n"
    fi
  fi
}

main "$@"
