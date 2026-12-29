#!/usr/bin/env bash
mkdir -p /opt/scripts/audit
cat <<'EOF' > /opt/scripts/audit/echo.sh
#!/usr/bin/env bash
# Production automation script: echo.sh (automation-audit-script-echo / sc202)
LOG_PREFIX="[sc202]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting echo.sh"
set -euo pipefail
# task: echo
deprecated_script_val
log "Completed echo.sh"
EOF
chmod 0644 /opt/scripts/audit/echo.sh
