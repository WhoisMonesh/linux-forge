#!/usr/bin/env bash
set -euo pipefail

# linux-forge installer for macOS and Linux
# Usage:
#   bash scripts/install.sh [--auto-up] [--ref=<branch-or-tag>] [--dir=<path>] [--dry-run]
#   bash scripts/install.sh --uninstall

REPO_URL="${LINUX_FORGE_REPO:-https://github.com/WhoisMonesh/linux-forge.git}"
INSTALL_DIR="${HOME}/.linux-forge"
BIN_DIR="${HOME}/.local/bin"
REF="main"
AUTO_UP=0
DRY_RUN=0

for arg in "$@"; do
  case "$arg" in
    --auto-up) AUTO_UP=1 ;;
    --dry-run) DRY_RUN=1 ;;
    --ref=*) REF="${arg#*=}" ;;
    --dir=*) INSTALL_DIR="${arg#*=}" ;;
    --uninstall)
      exec bash "$(dirname "${BASH_SOURCE[0]}")/uninstall.sh"
      ;;
    -h|--help)
      echo "Usage: install.sh [--auto-up] [--ref=<tag|branch>] [--dir=<path>] [--dry-run] [--uninstall]"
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

log() { printf '\033[32m[linux-forge]\033[0m %s\n' "$*"; }
warn() { printf '\033[33m[warn]\033[0m %s\n' "$*"; }
die() { printf '\033[31m[error]\033[0m %s\n' "$*" >&2; exit 1; }

OS="$(uname -s)"
ARCH="$(uname -m)"
log "Detected ${OS}/${ARCH}"

# Ensure Homebrew / local bins are discoverable
for p in "/opt/homebrew/bin" "/usr/local/bin" "${HOME}/.local/bin"; do
  [ -d "$p" ] && case ":$PATH:" in *":$p:"*) ;; *) export PATH="$p:$PATH" ;; esac
done

# Check prerequisites (Go, Node, Python3, Git)
has() { command -v "$1" >/dev/null 2>&1; }

install_hint() {
  local pkg="$1"
  if [ "$OS" = "Darwin" ] && has brew; then
    log "Installing ${pkg} via Homebrew..."
    run brew install "$pkg"
  elif [ "$OS" = "Linux" ] && has apt-get; then
    log "Installing ${pkg} via apt-get..."
    run sudo apt-get update -qq && run sudo apt-get install -y "$pkg"
  else
    die "Missing required tool '${pkg}'. Please install it and re-run."
  fi
}

has git || install_hint git
has go || install_hint go
has node || install_hint node
has python3 || warn "python3 not found (optional; needed for './lf validate')"

if [ -d "${INSTALL_DIR}/.git" ]; then
  log "Updating existing install in ${INSTALL_DIR} (${REF})..."
  run git -C "$INSTALL_DIR" fetch --all --tags
  run git -C "$INSTALL_DIR" checkout "$REF"
  run git -C "$INSTALL_DIR" pull --ff-only origin "$REF" || true
elif [ -f "$(pwd)/lf" ] && [ -d "$(pwd)/banks" ]; then
  log "Installing from local checkout: $(pwd)"
  if [ "$(pwd)" != "$INSTALL_DIR" ]; then
    run mkdir -p "$INSTALL_DIR"
    run cp -R "$(pwd)/." "$INSTALL_DIR/"
  fi
else
  log "Cloning ${REPO_URL} (${REF}) into ${INSTALL_DIR}..."
  run git clone --branch "$REF" --depth 1 "$REPO_URL" "$INSTALL_DIR"
fi

if [ "$DRY_RUN" -eq 0 ]; then
  cd "$INSTALL_DIR"
  chmod +x lf scripts/*.sh 2>/dev/null || true
  if has python3; then
    log "Validating all labs..."
    ./lf validate
  fi
  log "Building Go server (zero external deps) & React/xterm.js UI..."
  mkdir -p bin
  go build -o bin/lf-server ./cmd/lf-server
  (cd web && npm install --no-audit --no-fund && npm run build)
fi

run mkdir -p "$BIN_DIR"
run ln -sfn "${INSTALL_DIR}/lf" "${BIN_DIR}/linux-forge"
log "Linked command: ${BIN_DIR}/linux-forge -> ${INSTALL_DIR}/lf"

case ":$PATH:" in
  *":${BIN_DIR}:"*) ;;
  *) warn "Add '${BIN_DIR}' to your PATH to run 'linux-forge' from anywhere." ;;
esac

log "Installation complete!"
if [ "$AUTO_UP" -eq 1 ] && [ "$DRY_RUN" -eq 0 ]; then
  log "Launching linux-forge at http://localhost:8091 ..."
  if [ "$OS" = "Darwin" ]; then
    (sleep 2 && open "http://localhost:8091") >/dev/null 2>&1 &
  elif has xdg-open; then
    (sleep 2 && xdg-open "http://localhost:8091") >/dev/null 2>&1 &
  fi
  exec "${INSTALL_DIR}/lf" up
else
  echo ""
  echo "  Start anytime with:   linux-forge up"
  echo "  Open in browser:      http://localhost:8091"
  echo "  Uninstall cleanly:    bash ${INSTALL_DIR}/scripts/uninstall.sh"
fi
