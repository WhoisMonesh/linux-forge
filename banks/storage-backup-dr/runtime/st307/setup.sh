#!/usr/bin/env bash
mkdir -p /usr/local/bin
cat <<'EOF' > /usr/local/bin/restic-mail.sh
#!/usr/bin/env bash
# Production automation script: restic-mail.sh (restic-backup-script-mail-re / st307)
LOG_PREFIX="[st307]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting restic-mail.sh"
set -euo pipefail
echo old_backup_dataset
log "Completed restic-mail.sh"
EOF
chmod 0644 /usr/local/bin/restic-mail.sh
