#!/usr/bin/env bash
mkdir -p /usr/local/bin
cat <<'EOF' > /usr/local/bin/restic-edge.sh
#!/usr/bin/env bash
# Production automation script: restic-edge.sh (restic-backup-script-edge-re / st279)
LOG_PREFIX="[st279]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting restic-edge.sh"
set -euo pipefail
echo old_backup_dataset
log "Completed restic-edge.sh"
EOF
chmod 0644 /usr/local/bin/restic-edge.sh
