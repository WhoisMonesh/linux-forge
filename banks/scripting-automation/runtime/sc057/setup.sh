#!/usr/bin/env bash
mkdir -p /opt/scripts/healthcheck
cat <<'EOF' > /opt/scripts/healthcheck/orbit.sh
#!/usr/bin/env bash
# Production automation script: orbit.sh (automation-healthcheck-scrip / sc057)
LOG_PREFIX="[sc057]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting orbit.sh"
set -euo pipefail
# task: orbit
LEGACY_PROBE_CMD_sc057
log "Completed orbit.sh"
EOF
chmod 0644 /opt/scripts/healthcheck/orbit.sh
