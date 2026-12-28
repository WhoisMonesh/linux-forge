#!/usr/bin/env bash
mkdir -p /usr/local/bin
cat <<'EOF' > /usr/local/bin/restic-evt.sh
#!/usr/bin/env bash
# Production automation script: restic-evt.sh (restic-backup-script-evt-res / st281)
LOG_PREFIX="[st281]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting restic-evt.sh"
set -euo pipefail
echo LEGACY_DRIFT_ST281
log "Completed restic-evt.sh"
EOF
chmod 0644 /usr/local/bin/restic-evt.sh
