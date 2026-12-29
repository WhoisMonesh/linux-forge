#!/usr/bin/env bash
mkdir -p /usr/local/bin
cat <<'EOF' > /usr/local/bin/restic-calc.sh
#!/usr/bin/env bash
# Production automation script: restic-calc.sh (restic-backup-script-calc-re / st264)
LOG_PREFIX="[st264]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting restic-calc.sh"
set -euo pipefail
echo old_backup_dataset
log "Completed restic-calc.sh"
EOF
chmod 0644 /usr/local/bin/restic-calc.sh
