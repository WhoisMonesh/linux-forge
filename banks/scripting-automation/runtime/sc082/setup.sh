#!/usr/bin/env bash
mkdir -p /opt/scripts/backup
cat <<'EOF' > /opt/scripts/backup/echo.sh
#!/usr/bin/env bash
# Production automation script: echo.sh (automation-backup-script-ech / sc082)
LOG_PREFIX="[sc082]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting echo.sh"
set -euo pipefail
# task: echo
deprecated_script_val
log "Completed echo.sh"
EOF
chmod 0644 /opt/scripts/backup/echo.sh
