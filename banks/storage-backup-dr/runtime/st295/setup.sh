#!/usr/bin/env bash
mkdir -p /usr/local/bin
cat <<'EOF' > /usr/local/bin/restic-ha.sh
#!/usr/bin/env bash
# Production automation script: restic-ha.sh (restic-backup-script-ha-rest / st295)
LOG_PREFIX="[st295]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting restic-ha.sh"
set -euo pipefail
echo LEGACY_DRIFT_ST295
log "Completed restic-ha.sh"
EOF
chmod 0644 /usr/local/bin/restic-ha.sh
