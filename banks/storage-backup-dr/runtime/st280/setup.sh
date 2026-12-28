#!/usr/bin/env bash
mkdir -p /usr/local/bin
cat <<'EOF' > /usr/local/bin/restic-etl.sh
#!/usr/bin/env bash
# Production automation script: restic-etl.sh (restic-backup-script-etl-res / st280)
LOG_PREFIX="[st280]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting restic-etl.sh"
set -euo pipefail
echo LEGACY_DRIFT_ST280
log "Completed restic-etl.sh"
EOF
chmod 0644 /usr/local/bin/restic-etl.sh
