#!/usr/bin/env bash
mkdir -p /usr/local/bin
cat <<'EOF' > /usr/local/bin/restic-ci.sh
#!/usr/bin/env bash
# Production automation script: restic-ci.sh (restic-backup-script-ci-rest / st269)
LOG_PREFIX="[st269]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting restic-ci.sh"
set -euo pipefail
echo old_backup_dataset
log "Completed restic-ci.sh"
EOF
chmod 0644 /usr/local/bin/restic-ci.sh
