#!/usr/bin/env bash
mkdir -p /opt/scripts/healthcheck
cat <<'EOF' > /opt/scripts/healthcheck/oxide.sh
#!/usr/bin/env bash
# Production automation script: oxide.sh (automation-healthcheck-scrip / sc059)
LOG_PREFIX="[sc059]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting oxide.sh"
set -euo pipefail
# task: oxide
LEGACY_PROBE_CMD_sc059
log "Completed oxide.sh"
EOF
chmod 0644 /opt/scripts/healthcheck/oxide.sh
