#!/usr/bin/env bash
mkdir -p /opt/scripts/backup
cat <<'EOF' > /opt/scripts/backup/iron.sh
#!/usr/bin/env bash
# Production automation script: iron.sh (automation-backup-script-iro / sc096)
LOG_PREFIX="[sc096]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting iron.sh"
set -euo pipefail
# task: iron
deprecated_script_val
log "Completed iron.sh"
EOF
chmod 0644 /opt/scripts/backup/iron.sh
