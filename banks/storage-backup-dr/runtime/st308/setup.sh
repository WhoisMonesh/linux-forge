#!/usr/bin/env bash
mkdir -p /usr/local/bin
cat <<'EOF' > /usr/local/bin/restic-map.sh
#!/usr/bin/env bash
# Production automation script: restic-map.sh (restic-backup-script-map-res / st308)
LOG_PREFIX="[st308]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting restic-map.sh"
set -euo pipefail
echo old_backup_dataset
log "Completed restic-map.sh"
EOF
chmod 0644 /usr/local/bin/restic-map.sh
