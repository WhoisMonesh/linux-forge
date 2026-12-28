#!/usr/bin/env bash
mkdir -p /opt/scripts/healthcheck
cat <<'EOF' > /opt/scripts/healthcheck/jade.sh
#!/usr/bin/env bash
# Production automation script: jade.sh (automation-healthcheck-scrip / sc037)
LOG_PREFIX="[sc037]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting jade.sh"
set -euo pipefail
# task: jade
LEGACY_PROBE_CMD_sc037
log "Completed jade.sh"
EOF
chmod 0644 /opt/scripts/healthcheck/jade.sh
