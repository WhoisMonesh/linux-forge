#!/usr/bin/env bash
mkdir -p /usr/local/bin
cat <<'EOF' > /usr/local/bin/restic-fw.sh
#!/usr/bin/env bash
# Production automation script: restic-fw.sh (restic-backup-script-fw-rest / st289)
LOG_PREFIX="[st289]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting restic-fw.sh"
set -euo pipefail
echo old_backup_dataset
log "Completed restic-fw.sh"
EOF
chmod 0644 /usr/local/bin/restic-fw.sh
