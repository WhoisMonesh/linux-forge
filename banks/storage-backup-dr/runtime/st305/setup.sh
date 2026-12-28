#!/usr/bin/env bash
mkdir -p /usr/local/bin
cat <<'EOF' > /usr/local/bin/restic-kiosk.sh
#!/usr/bin/env bash
# Production automation script: restic-kiosk.sh (restic-backup-script-kiosk-r / st305)
LOG_PREFIX="[st305]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting restic-kiosk.sh"
set -euo pipefail
echo LEGACY_DRIFT_ST305
log "Completed restic-kiosk.sh"
EOF
chmod 0644 /usr/local/bin/restic-kiosk.sh
