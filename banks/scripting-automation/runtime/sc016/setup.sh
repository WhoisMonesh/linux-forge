#!/usr/bin/env bash
mkdir -p /opt/scripts/healthcheck
cat <<'EOF' > /opt/scripts/healthcheck/cloud.sh
#!/usr/bin/env bash
# Production automation script: cloud.sh (automation-healthcheck-scrip / sc016)
LOG_PREFIX="[sc016]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting cloud.sh"
set -euo pipefail
# task: cloud
LEGACY_PROBE_CMD_sc016
log "Completed cloud.sh"
EOF
chmod 0644 /opt/scripts/healthcheck/cloud.sh
