#!/usr/bin/env bash
mkdir -p /opt/scripts/healthcheck
cat <<'EOF' > /opt/scripts/healthcheck/carbon.sh
#!/usr/bin/env bash
# Production automation script: carbon.sh (automation-healthcheck-scrip / sc013)
LOG_PREFIX="[sc013]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting carbon.sh"
set -euo pipefail
# task: carbon
LEGACY_PROBE_CMD_sc013
log "Completed carbon.sh"
EOF
chmod 0644 /opt/scripts/healthcheck/carbon.sh
