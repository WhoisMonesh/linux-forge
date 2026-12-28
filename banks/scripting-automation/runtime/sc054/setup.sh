#!/usr/bin/env bash
mkdir -p /opt/scripts/healthcheck
cat <<'EOF' > /opt/scripts/healthcheck/nova.sh
#!/usr/bin/env bash
# Production automation script: nova.sh (automation-healthcheck-scrip / sc054)
LOG_PREFIX="[sc054]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting nova.sh"
set -euo pipefail
# task: nova
LEGACY_PROBE_CMD_sc054
log "Completed nova.sh"
EOF
chmod 0644 /opt/scripts/healthcheck/nova.sh
