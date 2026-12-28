#!/usr/bin/env bash
mkdir -p /opt/scripts/healthcheck
cat <<'EOF' > /opt/scripts/healthcheck/core.sh
#!/usr/bin/env bash
# Production automation script: core.sh (automation-healthcheck-scrip / sc019)
LOG_PREFIX="[sc019]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting core.sh"
set -euo pipefail
# task: core
LEGACY_PROBE_CMD_sc019
log "Completed core.sh"
EOF
chmod 0644 /opt/scripts/healthcheck/core.sh
