#!/usr/bin/env bash
set -euo pipefail

# linux-forge uninstaller for macOS and Linux
# Flags: --keep-data | --remove-all | --dry-run

INSTALL_DIR="${HOME}/.linux-forge"
BIN_LINK="${HOME}/.local/bin/linux-forge"
MODE=""
DRY_RUN=0

for arg in "$@"; do
  case "$arg" in
    --keep-data) MODE="keep" ;;
    --remove-all) MODE="all" ;;
    --dry-run) DRY_RUN=1 ;;
    -h|--help)
      echo "Usage: uninstall.sh [--keep-data | --remove-all] [--dry-run]"
      exit 0
      ;;
  esac
done

run() {
  if [ "$DRY_RUN" -eq 1 ]; then
    echo "[dry-run] $*"
  else
    "$@"
  fi
}

log() { printf '\033[36m[linux-forge]\033[0m %s\n' "$*"; }

if [ -z "$MODE" ]; then
  if [ -t 0 ]; then
    echo "Choose uninstall mode for linux-forge:"
    echo "  1) Remove linux-forge & keep attempt history (.data/history.json) [Recommended]"
    echo "  2) Remove EVERYTHING (app + .data/ sandbox & history)"
    read -r -p "Selection [1/2]: " choice
    case "${choice:-1}" in
      2) MODE="all" ;;
      *) MODE="keep" ;;
    esac
  else
    MODE="keep"
  fi
fi

log "Stopping any running lf-server process..."
if [ "$DRY_RUN" -eq 1 ]; then
  echo "[dry-run] pkill -f lf-server || true"
else
  pkill -f "bin/lf-server" 2>/dev/null || true
fi

if [ -L "$BIN_LINK" ] || [ -f "$BIN_LINK" ]; then
  log "Removing launcher ${BIN_LINK}..."
  run rm -f "$BIN_LINK"
fi

if [ "$MODE" = "keep" ] && [ -f "${INSTALL_DIR}/.data/history.json" ]; then
  BACKUP="${HOME}/linux-forge-history-backup.json"
  log "Backing up attempt history to ${BACKUP}..."
  run cp "${INSTALL_DIR}/.data/history.json" "$BACKUP"
fi

if [ -d "$INSTALL_DIR" ]; then
  log "Removing ${INSTALL_DIR}..."
  run rm -rf "$INSTALL_DIR"
else
  log "No install directory found at ${INSTALL_DIR}."
fi

log "linux-forge uninstalled cleanly."
