#!/usr/bin/env bash
mkdir -p /opt/scripts/healthcheck
cat <<'EOF' > /opt/scripts/healthcheck/iron.sh
#!/usr/bin/env bash
# Production automation script: iron.sh (automation-healthcheck-scrip / sc036)
LOG_PREFIX="[sc036]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting iron.sh"
set -euo pipefail
# task: iron
LEGACY_PROBE_CMD_sc036
log "Completed iron.sh"
EOF
chmod 0644 /opt/scripts/healthcheck/iron.sh
