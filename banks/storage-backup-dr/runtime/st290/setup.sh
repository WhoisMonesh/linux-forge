#!/usr/bin/env bash
mkdir -p /usr/local/bin
cat <<'EOF' > /usr/local/bin/restic-geo.sh
#!/usr/bin/env bash
# Production automation script: restic-geo.sh (restic-backup-script-geo-res / st290)
LOG_PREFIX="[st290]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting restic-geo.sh"
set -euo pipefail
echo old_backup_dataset
log "Completed restic-geo.sh"
EOF
chmod 0644 /usr/local/bin/restic-geo.sh
