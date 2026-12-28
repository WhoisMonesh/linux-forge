#!/usr/bin/env bash
mkdir -p /opt/scripts/healthcheck
cat <<'EOF' > /opt/scripts/healthcheck/helix.sh
#!/usr/bin/env bash
# Production automation script: helix.sh (automation-healthcheck-scrip / sc034)
LOG_PREFIX="[sc034]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting helix.sh"
set -euo pipefail
# task: helix
LEGACY_PROBE_CMD_sc034
log "Completed helix.sh"
EOF
chmod 0644 /opt/scripts/healthcheck/helix.sh
