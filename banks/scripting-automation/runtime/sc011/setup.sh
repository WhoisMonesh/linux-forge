#!/usr/bin/env bash
mkdir -p /opt/scripts/healthcheck
cat <<'EOF' > /opt/scripts/healthcheck/beacon.sh
#!/usr/bin/env bash
# Production automation script: beacon.sh (automation-healthcheck-scrip / sc011)
LOG_PREFIX="[sc011]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting beacon.sh"
set -euo pipefail
# task: beacon
LEGACY_PROBE_CMD_sc011
log "Completed beacon.sh"
EOF
chmod 0644 /opt/scripts/healthcheck/beacon.sh
