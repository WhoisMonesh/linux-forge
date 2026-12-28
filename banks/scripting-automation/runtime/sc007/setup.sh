#!/usr/bin/env bash
mkdir -p /opt/scripts/healthcheck
cat <<'EOF' > /opt/scripts/healthcheck/theta.sh
#!/usr/bin/env bash
# Production automation script: theta.sh (automation-healthcheck-scrip / sc007)
LOG_PREFIX="[sc007]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting theta.sh"
set -euo pipefail
# task: theta
LEGACY_PROBE_CMD_sc007
log "Completed theta.sh"
EOF
chmod 0644 /opt/scripts/healthcheck/theta.sh
