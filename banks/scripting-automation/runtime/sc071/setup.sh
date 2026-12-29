#!/usr/bin/env bash
mkdir -p /opt/scripts/backup
cat <<'EOF' > /opt/scripts/backup/beacon.sh
#!/usr/bin/env bash
# Production automation script: beacon.sh (automation-backup-script-bea / sc071)
LOG_PREFIX="[sc071]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting beacon.sh"
set -euo pipefail
# task: beacon
deprecated_script_val
log "Completed beacon.sh"
EOF
chmod 0644 /opt/scripts/backup/beacon.sh
