#!/usr/bin/env bash
mkdir -p /usr/local/bin
cat <<'EOF' > /usr/local/bin/restic-alert.sh
#!/usr/bin/env bash
# Production automation script: restic-alert.sh (restic-backup-script-alert-r / st251)
LOG_PREFIX="[st251]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting restic-alert.sh"
set -euo pipefail
echo old_backup_dataset
log "Completed restic-alert.sh"
EOF
chmod 0644 /usr/local/bin/restic-alert.sh
