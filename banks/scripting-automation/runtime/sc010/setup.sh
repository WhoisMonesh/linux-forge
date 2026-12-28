#!/usr/bin/env bash
mkdir -p /opt/scripts/healthcheck
cat <<'EOF' > /opt/scripts/healthcheck/atlas.sh
#!/usr/bin/env bash
# Production automation script: atlas.sh (automation-healthcheck-scrip / sc010)
LOG_PREFIX="[sc010]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting atlas.sh"
set -euo pipefail
# task: atlas
LEGACY_PROBE_CMD_sc010
log "Completed atlas.sh"
EOF
chmod 0644 /opt/scripts/healthcheck/atlas.sh
