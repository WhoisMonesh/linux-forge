#!/usr/bin/env bash
mkdir -p /usr/local/bin
cat <<'EOF' > /usr/local/bin/restic-img.sh
#!/usr/bin/env bash
# Production automation script: restic-img.sh (restic-backup-script-img-res / st300)
LOG_PREFIX="[st300]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting restic-img.sh"
set -euo pipefail
echo old_backup_dataset
log "Completed restic-img.sh"
EOF
chmod 0644 /usr/local/bin/restic-img.sh
