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
    printf "    1) Remove linux-forge & keep runtimes  %b(Recommended — backs up history.json, keeps Docker/OrbStack)%b\n" "${GREEN}" "${RESET}"
    printf "    2) Remove EVERYTHING                   (Also deletes .data/ & uninstalls OrbStack / Docker / Apple container)\n"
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

  # 2. Clean optional Docker compose stack
  if command -v docker >/dev/null 2>&1 && docker info >/dev/null 2>&1; then
    if [ -f "$INSTALL_DIR/deploy/linux/compose.yaml" ]; then
      step "Removing optional linux-forge Docker containers"
      run docker compose -f "$INSTALL_DIR/deploy/linux/compose.yaml" down -v --remove-orphans || true
      ok "Docker resources cleaned"
    fi
  fi

  # 3. Backup history if keeping data
  if [ "$REMOVE_RUNTIME" -eq 0 ] && [ -f "$INSTALL_DIR/.data/history.json" ]; then
    BACKUP="$HOME/linux-forge-history-backup.json"
    step "Backing up attempt history"
    run cp "$INSTALL_DIR/.data/history.json" "$BACKUP"
    ok "Saved backup to ${BACKUP}"
  fi

  # 4. Remove Homebrew formula / tap if present
  if command -v brew >/dev/null 2>&1; then
    if brew list --formula linux-forge >/dev/null 2>&1; then
      step "Uninstalling Homebrew package"
      run brew uninstall linux-forge </dev/null || true
      ok "Removed Homebrew linux-forge"
    fi
  fi

  # 5. Remove CLI symlink & install directory
  step "Removing local installation files"
  if [ -e "$BIN_DIR/linux-forge" ] || [ -L "$BIN_DIR/linux-forge" ]; then
    run rm -f "$BIN_DIR/linux-forge"
    ok "Removed ${BIN_DIR}/linux-forge"
  fi
  if [ -d "$INSTALL_DIR" ]; then
    run rm -rf "$INSTALL_DIR"
    ok "Removed ${INSTALL_DIR}"
  fi

  # 6. Clean PATH entry added by install.sh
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

  # 7. Optional: remove OrbStack / Docker Desktop / Apple container (--remove-runtime)
  if [ "$REMOVE_RUNTIME" -eq 1 ]; then
    step "Removing optional container runtimes (--remove-runtime)"
    if command -v orbctl >/dev/null 2>&1; then
      run orbctl stop </dev/null || true
    fi
    if command -v brew >/dev/null 2>&1; then
      brew list --cask orbstack >/dev/null 2>&1 && run brew uninstall --cask orbstack </dev/null || true
      brew list --cask docker-desktop >/dev/null 2>&1 && run brew uninstall --cask docker-desktop </dev/null || true
      brew list --cask docker >/dev/null 2>&1 && run brew uninstall --cask docker </dev/null || true
      brew list --formula container >/dev/null 2>&1 && run brew uninstall container </dev/null || true
    fi
    [ -d "/Applications/OrbStack.app" ] && run rm -rf "/Applications/OrbStack.app" || true
    [ -d "/Applications/Docker.app" ] && run rm -rf "/Applications/Docker.app" || true
    [ -d "$HOME/.orbstack" ] && run rm -rf "$HOME/.orbstack" || true
    [ -d "$HOME/.docker" ] && run rm -rf "$HOME/.docker" || true
    ok "Container runtimes cleaned"
  fi

  if [ "$DRY_RUN" -eq 1 ]; then
    printf "\n%bDry run complete — nothing was deleted.%b\n" "${YELLOW}${BOLD}" "${RESET}"
  else
    printf "\n%blinux-forge has been completely removed from your system.%b\n" "${GREEN}${BOLD}" "${RESET}"
    if [ "$REMOVE_RUNTIME" -eq 0 ]; then
      printf "  (Optional container runtimes were kept. Re-run with --remove-runtime to remove them too.)\n"
    fi
  fi
}

main "$@"
