#!/usr/bin/env bash
mkdir -p /usr/local/bin
cat <<'EOF' > /usr/local/bin/restic-cache.sh
#!/usr/bin/env bash
# Production automation script: restic-cache.sh (restic-backup-script-cache-r / st263)
LOG_PREFIX="[st263]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting restic-cache.sh"
set -euo pipefail
echo old_backup_dataset
log "Completed restic-cache.sh"
EOF
chmod 0644 /usr/local/bin/restic-cache.sh
