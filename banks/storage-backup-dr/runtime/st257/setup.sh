#!/usr/bin/env bash
mkdir -p /usr/local/bin
cat <<'EOF' > /usr/local/bin/restic-bak.sh
#!/usr/bin/env bash
# Production automation script: restic-bak.sh (restic-backup-script-bak-res / st257)
LOG_PREFIX="[st257]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting restic-bak.sh"
set -euo pipefail
echo old_backup_dataset
log "Completed restic-bak.sh"
EOF
chmod 0644 /usr/local/bin/restic-bak.sh
