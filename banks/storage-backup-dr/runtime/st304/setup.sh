#!/usr/bin/env bash
mkdir -p /usr/local/bin
cat <<'EOF' > /usr/local/bin/restic-key.sh
#!/usr/bin/env bash
# Production automation script: restic-key.sh (restic-backup-script-key-res / st304)
LOG_PREFIX="[st304]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting restic-key.sh"
set -euo pipefail
echo old_backup_dataset
log "Completed restic-key.sh"
EOF
chmod 0644 /usr/local/bin/restic-key.sh
