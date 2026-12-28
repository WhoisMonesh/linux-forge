#!/usr/bin/env bash
mkdir -p /opt/scripts/healthcheck
cat <<'EOF' > /opt/scripts/healthcheck/meteor.sh
#!/usr/bin/env bash
# Production automation script: meteor.sh (automation-healthcheck-scrip / sc050)
LOG_PREFIX="[sc050]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting meteor.sh"
set -euo pipefail
# task: meteor
LEGACY_PROBE_CMD_sc050
log "Completed meteor.sh"
EOF
chmod 0644 /opt/scripts/healthcheck/meteor.sh
