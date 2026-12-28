#!/usr/bin/env bash
mkdir -p /opt/scripts/healthcheck
cat <<'EOF' > /opt/scripts/healthcheck/edge.sh
#!/usr/bin/env bash
# Production automation script: edge.sh (automation-healthcheck-scrip / sc023)
LOG_PREFIX="[sc023]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting edge.sh"
set -euo pipefail
# task: edge
LEGACY_PROBE_CMD_sc023
log "Completed edge.sh"
EOF
chmod 0644 /opt/scripts/healthcheck/edge.sh
