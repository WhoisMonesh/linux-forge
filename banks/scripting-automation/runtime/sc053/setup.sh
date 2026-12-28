#!/usr/bin/env bash
mkdir -p /opt/scripts/healthcheck
cat <<'EOF' > /opt/scripts/healthcheck/node.sh
#!/usr/bin/env bash
# Production automation script: node.sh (automation-healthcheck-scrip / sc053)
LOG_PREFIX="[sc053]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting node.sh"
set -euo pipefail
# task: node
LEGACY_PROBE_CMD_sc053
log "Completed node.sh"
EOF
chmod 0644 /opt/scripts/healthcheck/node.sh
