#!/usr/bin/env bash
mkdir -p /opt/scripts/healthcheck
cat <<'EOF' > /opt/scripts/healthcheck/echo.sh
#!/usr/bin/env bash
# Production automation script: echo.sh (automation-healthcheck-scrip / sc022)
LOG_PREFIX="[sc022]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting echo.sh"
set -euo pipefail
# task: echo
LEGACY_PROBE_CMD_sc022
log "Completed echo.sh"
EOF
chmod 0644 /opt/scripts/healthcheck/echo.sh
