#!/usr/bin/env bash
mkdir -p /opt/scripts/healthcheck
cat <<'EOF' > /opt/scripts/healthcheck/cedar.sh
#!/usr/bin/env bash
# Production automation script: cedar.sh (automation-healthcheck-scrip / sc014)
LOG_PREFIX="[sc014]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting cedar.sh"
set -euo pipefail
# task: cedar
LEGACY_PROBE_CMD_sc014
log "Completed cedar.sh"
EOF
chmod 0644 /opt/scripts/healthcheck/cedar.sh
