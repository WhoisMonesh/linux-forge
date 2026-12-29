#!/usr/bin/env bash
mkdir -p /usr/local/bin
cat <<'EOF' > /usr/local/bin/restic-auth.sh
#!/usr/bin/env bash
# Production automation script: restic-auth.sh (restic-backup-script-auth-re / st255)
LOG_PREFIX="[st255]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting restic-auth.sh"
set -euo pipefail
echo old_backup_dataset
log "Completed restic-auth.sh"
EOF
chmod 0644 /usr/local/bin/restic-auth.sh
