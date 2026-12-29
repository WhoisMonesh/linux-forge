#!/usr/bin/env bash
mkdir -p /usr/local/bin
cat <<'EOF' > /usr/local/bin/restic-log.sh
#!/usr/bin/env bash
# Production automation script: restic-log.sh (restic-backup-script-log-res / st306)
LOG_PREFIX="[st306]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting restic-log.sh"
set -euo pipefail
echo old_backup_dataset
log "Completed restic-log.sh"
EOF
chmod 0644 /usr/local/bin/restic-log.sh
