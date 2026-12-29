#!/usr/bin/env bash
mkdir -p /usr/local/bin
cat <<'EOF' > /usr/local/bin/restic-cron.sh
#!/usr/bin/env bash
# Production automation script: restic-cron.sh (restic-backup-script-cron-re / st274)
LOG_PREFIX="[st274]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting restic-cron.sh"
set -euo pipefail
echo old_backup_dataset
log "Completed restic-cron.sh"
EOF
chmod 0644 /usr/local/bin/restic-cron.sh
