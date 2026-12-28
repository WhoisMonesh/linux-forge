#!/usr/bin/env bash
mkdir -p /opt/scripts/healthcheck
cat <<'EOF' > /opt/scripts/healthcheck/kite.sh
#!/usr/bin/env bash
# Production automation script: kite.sh (automation-healthcheck-scrip / sc040)
LOG_PREFIX="[sc040]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting kite.sh"
set -euo pipefail
# task: kite
LEGACY_PROBE_CMD_sc040
log "Completed kite.sh"
EOF
chmod 0644 /opt/scripts/healthcheck/kite.sh
