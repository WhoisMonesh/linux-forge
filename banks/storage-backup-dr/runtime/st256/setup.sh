#!/usr/bin/env bash
mkdir -p /usr/local/bin
cat <<'EOF' > /usr/local/bin/restic-auto.sh
#!/usr/bin/env bash
# Production automation script: restic-auto.sh (restic-backup-script-auto-re / st256)
LOG_PREFIX="[st256]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting restic-auto.sh"
set -euo pipefail
echo LEGACY_DRIFT_ST256
log "Completed restic-auto.sh"
EOF
chmod 0644 /usr/local/bin/restic-auto.sh
