#!/usr/bin/env bash
mkdir -p /usr/local/bin
cat <<'EOF' > /usr/local/bin/restic-crm.sh
#!/usr/bin/env bash
# Production automation script: restic-crm.sh (restic-backup-script-crm-res / st273)
LOG_PREFIX="[st273]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting restic-crm.sh"
set -euo pipefail
echo LEGACY_DRIFT_ST273
log "Completed restic-crm.sh"
EOF
chmod 0644 /usr/local/bin/restic-crm.sh
