#!/usr/bin/env bash
mkdir -p /opt/scripts/healthcheck
cat <<'EOF' > /opt/scripts/healthcheck/horizon.sh
#!/usr/bin/env bash
# Production automation script: horizon.sh (automation-healthcheck-scrip / sc035)
LOG_PREFIX="[sc035]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting horizon.sh"
set -euo pipefail
# task: horizon
LEGACY_PROBE_CMD_sc035
log "Completed horizon.sh"
EOF
chmod 0644 /opt/scripts/healthcheck/horizon.sh
