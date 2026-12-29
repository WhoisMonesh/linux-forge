#!/usr/bin/env bash
mkdir -p /usr/local/bin
cat <<'EOF' > /usr/local/bin/restic-flow.sh
#!/usr/bin/env bash
# Production automation script: restic-flow.sh (restic-backup-script-flow-re / st287)
LOG_PREFIX="[st287]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting restic-flow.sh"
set -euo pipefail
echo old_backup_dataset
log "Completed restic-flow.sh"
EOF
chmod 0644 /usr/local/bin/restic-flow.sh
