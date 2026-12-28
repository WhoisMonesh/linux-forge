#!/usr/bin/env bash
mkdir -p /opt/scripts/healthcheck
cat <<'EOF' > /opt/scripts/healthcheck/forge.sh
#!/usr/bin/env bash
# Production automation script: forge.sh (automation-healthcheck-scrip / sc028)
LOG_PREFIX="[sc028]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting forge.sh"
set -euo pipefail
# task: forge
LEGACY_PROBE_CMD_sc028
log "Completed forge.sh"
EOF
chmod 0644 /opt/scripts/healthcheck/forge.sh
