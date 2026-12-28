#!/usr/bin/env bash
mkdir -p /usr/local/bin
cat <<'EOF' > /usr/local/bin/restic-idx.sh
#!/usr/bin/env bash
# Production automation script: restic-idx.sh (restic-backup-script-idx-res / st299)
LOG_PREFIX="[st299]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting restic-idx.sh"
set -euo pipefail
echo LEGACY_DRIFT_ST299
log "Completed restic-idx.sh"
EOF
chmod 0644 /usr/local/bin/restic-idx.sh
