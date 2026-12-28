#!/usr/bin/env bash
mkdir -p /opt/scripts/healthcheck
cat <<'EOF' > /opt/scripts/healthcheck/nexus.sh
#!/usr/bin/env bash
# Production automation script: nexus.sh (automation-healthcheck-scrip / sc051)
LOG_PREFIX="[sc051]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting nexus.sh"
set -euo pipefail
# task: nexus
LEGACY_PROBE_CMD_sc051
log "Completed nexus.sh"
EOF
chmod 0644 /opt/scripts/healthcheck/nexus.sh
