#!/usr/bin/env bash
mkdir -p /usr/local/bin
cat <<'EOF' > /usr/local/bin/restic-core.sh
#!/usr/bin/env bash
# Production automation script: restic-core.sh (restic-backup-script-core-re / st272)
LOG_PREFIX="[st272]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting restic-core.sh"
set -euo pipefail
echo old_backup_dataset
log "Completed restic-core.sh"
EOF
chmod 0644 /usr/local/bin/restic-core.sh
