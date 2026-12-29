#!/usr/bin/env bash
mkdir -p /usr/local/bin
cat <<'EOF' > /usr/local/bin/restic-batch.sh
#!/usr/bin/env bash
# Production automation script: restic-batch.sh (restic-backup-script-batch-r / st258)
LOG_PREFIX="[st258]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting restic-batch.sh"
set -euo pipefail
echo old_backup_dataset
log "Completed restic-batch.sh"
EOF
chmod 0644 /usr/local/bin/restic-batch.sh
