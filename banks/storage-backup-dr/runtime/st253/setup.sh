#!/usr/bin/env bash
mkdir -p /usr/local/bin
cat <<'EOF' > /usr/local/bin/restic-app.sh
#!/usr/bin/env bash
# Production automation script: restic-app.sh (restic-backup-script-app-res / st253)
LOG_PREFIX="[st253]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting restic-app.sh"
set -euo pipefail
echo LEGACY_DRIFT_ST253
log "Completed restic-app.sh"
EOF
chmod 0644 /usr/local/bin/restic-app.sh
