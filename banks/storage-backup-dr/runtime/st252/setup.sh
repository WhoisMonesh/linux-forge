#!/usr/bin/env bash
mkdir -p /usr/local/bin
cat <<'EOF' > /usr/local/bin/restic-api.sh
#!/usr/bin/env bash
# Production automation script: restic-api.sh (restic-backup-script-api-res / st252)
LOG_PREFIX="[st252]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting restic-api.sh"
set -euo pipefail
echo old_backup_dataset
log "Completed restic-api.sh"
EOF
chmod 0644 /usr/local/bin/restic-api.sh
