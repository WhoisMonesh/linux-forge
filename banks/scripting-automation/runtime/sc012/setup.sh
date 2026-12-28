#!/usr/bin/env bash
mkdir -p /opt/scripts/healthcheck
cat <<'EOF' > /opt/scripts/healthcheck/bridge.sh
#!/usr/bin/env bash
# Production automation script: bridge.sh (automation-healthcheck-scrip / sc012)
LOG_PREFIX="[sc012]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting bridge.sh"
set -euo pipefail
# task: bridge
LEGACY_PROBE_CMD_sc012
log "Completed bridge.sh"
EOF
chmod 0644 /opt/scripts/healthcheck/bridge.sh
