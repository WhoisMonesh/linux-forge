#!/usr/bin/env bash
mkdir -p /opt/scripts/healthcheck
cat <<'EOF' > /opt/scripts/healthcheck/omega.sh
#!/usr/bin/env bash
# Production automation script: omega.sh (automation-healthcheck-scrip / sc008)
LOG_PREFIX="[sc008]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting omega.sh"
set -euo pipefail
# task: omega
LEGACY_PROBE_CMD_sc008
log "Completed omega.sh"
EOF
chmod 0644 /opt/scripts/healthcheck/omega.sh
