#!/usr/bin/env bash
mkdir -p /usr/local/bin
cat <<'EOF' > /usr/local/bin/restic-chat.sh
#!/usr/bin/env bash
# Production automation script: restic-chat.sh (restic-backup-script-chat-re / st268)
LOG_PREFIX="[st268]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting restic-chat.sh"
set -euo pipefail
echo old_backup_dataset
log "Completed restic-chat.sh"
EOF
chmod 0644 /usr/local/bin/restic-chat.sh
