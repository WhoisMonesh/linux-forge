#!/usr/bin/env bash
mkdir -p /usr/local/bin
cat <<'EOF' > /usr/local/bin/restic-flag.sh
#!/usr/bin/env bash
# Production automation script: restic-flag.sh (restic-backup-script-flag-re / st286)
LOG_PREFIX="[st286]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting restic-flag.sh"
set -euo pipefail
echo old_backup_dataset
log "Completed restic-flag.sh"
EOF
chmod 0644 /usr/local/bin/restic-flag.sh
