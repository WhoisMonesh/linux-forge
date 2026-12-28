#!/usr/bin/env bash
mkdir -p /usr/local/bin
cat <<'EOF' > /usr/local/bin/restic-data.sh
#!/usr/bin/env bash
# Production automation script: restic-data.sh (restic-backup-script-data-re / st275)
LOG_PREFIX="[st275]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting restic-data.sh"
set -euo pipefail
echo LEGACY_DRIFT_ST275
log "Completed restic-data.sh"
EOF
chmod 0644 /usr/local/bin/restic-data.sh
