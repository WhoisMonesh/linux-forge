#!/usr/bin/env bash
mkdir -p /usr/local/bin
cat <<'EOF' > /usr/local/bin/restic-cdn.sh
#!/usr/bin/env bash
# Production automation script: restic-cdn.sh (restic-backup-script-cdn-res / st266)
LOG_PREFIX="[st266]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting restic-cdn.sh"
set -euo pipefail
echo LEGACY_DRIFT_ST266
log "Completed restic-cdn.sh"
EOF
chmod 0644 /usr/local/bin/restic-cdn.sh
