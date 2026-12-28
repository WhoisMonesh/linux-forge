#!/usr/bin/env bash
mkdir -p /opt/scripts/healthcheck
cat <<'EOF' > /opt/scripts/healthcheck/falcon.sh
#!/usr/bin/env bash
# Production automation script: falcon.sh (automation-healthcheck-scrip / sc025)
LOG_PREFIX="[sc025]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting falcon.sh"
set -euo pipefail
# task: falcon
LEGACY_PROBE_CMD_sc025
log "Completed falcon.sh"
EOF
chmod 0644 /opt/scripts/healthcheck/falcon.sh
