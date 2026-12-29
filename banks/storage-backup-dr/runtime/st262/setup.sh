#!/usr/bin/env bash
mkdir -p /usr/local/bin
cat <<'EOF' > /usr/local/bin/restic-bus.sh
#!/usr/bin/env bash
# Production automation script: restic-bus.sh (restic-backup-script-bus-res / st262)
LOG_PREFIX="[st262]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting restic-bus.sh"
set -euo pipefail
echo old_backup_dataset
log "Completed restic-bus.sh"
EOF
chmod 0644 /usr/local/bin/restic-bus.sh
