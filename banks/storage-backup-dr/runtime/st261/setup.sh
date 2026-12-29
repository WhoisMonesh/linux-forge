#!/usr/bin/env bash
mkdir -p /usr/local/bin
cat <<'EOF' > /usr/local/bin/restic-boot.sh
#!/usr/bin/env bash
# Production automation script: restic-boot.sh (restic-backup-script-boot-re / st261)
LOG_PREFIX="[st261]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting restic-boot.sh"
set -euo pipefail
echo old_backup_dataset
log "Completed restic-boot.sh"
EOF
chmod 0644 /usr/local/bin/restic-boot.sh
