#!/usr/bin/env bash
mkdir -p /opt/scripts/healthcheck
cat <<'EOF' > /opt/scripts/healthcheck/fusion.sh
#!/usr/bin/env bash
# Production automation script: fusion.sh (automation-healthcheck-scrip / sc030)
LOG_PREFIX="[sc030]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting fusion.sh"
set -euo pipefail
# task: fusion
LEGACY_PROBE_CMD_sc030
log "Completed fusion.sh"
EOF
chmod 0644 /opt/scripts/healthcheck/fusion.sh
