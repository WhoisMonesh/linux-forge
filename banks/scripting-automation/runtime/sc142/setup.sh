#!/usr/bin/env bash
mkdir -p /opt/scripts/logscan
cat <<'EOF' > /opt/scripts/logscan/echo.sh
#!/usr/bin/env bash
# Production automation script: echo.sh (automation-logscan-script-ec / sc142)
LOG_PREFIX="[sc142]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting echo.sh"
set -euo pipefail
# task: echo
deprecated_script_val
log "Completed echo.sh"
EOF
chmod 0644 /opt/scripts/logscan/echo.sh
