#!/usr/bin/env bash
mkdir -p /opt/scripts/healthcheck
cat <<'EOF' > /opt/scripts/healthcheck/jet.sh
#!/usr/bin/env bash
# Production automation script: jet.sh (automation-healthcheck-scrip / sc038)
LOG_PREFIX="[sc038]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting jet.sh"
set -euo pipefail
# task: jet
LEGACY_PROBE_CMD_sc038
log "Completed jet.sh"
EOF
chmod 0644 /opt/scripts/healthcheck/jet.sh
