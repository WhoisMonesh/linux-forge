#!/usr/bin/env bash
mkdir -p /usr/local/bin
cat <<'EOF' > /usr/local/bin/restic-cart.sh
#!/usr/bin/env bash
# Production automation script: restic-cart.sh (restic-backup-script-cart-re / st265)
LOG_PREFIX="[st265]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting restic-cart.sh"
set -euo pipefail
echo old_backup_dataset
log "Completed restic-cart.sh"
EOF
chmod 0644 /usr/local/bin/restic-cart.sh
