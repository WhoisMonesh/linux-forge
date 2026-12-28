#!/usr/bin/env bash
mkdir -p /opt/scripts/healthcheck
cat <<'EOF' > /opt/scripts/healthcheck/granite.sh
#!/usr/bin/env bash
# Production automation script: granite.sh (automation-healthcheck-scrip / sc032)
LOG_PREFIX="[sc032]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting granite.sh"
set -euo pipefail
# task: granite
LEGACY_PROBE_CMD_sc032
log "Completed granite.sh"
EOF
chmod 0644 /opt/scripts/healthcheck/granite.sh
