#!/usr/bin/env bash
mkdir -p /usr/local/bin
cat <<'EOF' > /usr/local/bin/restic-db.sh
#!/usr/bin/env bash
# Production automation script: restic-db.sh (restic-backup-script-db-rest / st276)
LOG_PREFIX="[st276]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting restic-db.sh"
set -euo pipefail
echo LEGACY_DRIFT_ST276
log "Completed restic-db.sh"
EOF
chmod 0644 /usr/local/bin/restic-db.sh
