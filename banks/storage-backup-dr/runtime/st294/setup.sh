#!/usr/bin/env bash
mkdir -p /usr/local/bin
cat <<'EOF' > /usr/local/bin/restic-gw.sh
#!/usr/bin/env bash
# Production automation script: restic-gw.sh (restic-backup-script-gw-rest / st294)
LOG_PREFIX="[st294]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting restic-gw.sh"
set -euo pipefail
echo LEGACY_DRIFT_ST294
log "Completed restic-gw.sh"
EOF
chmod 0644 /usr/local/bin/restic-gw.sh
