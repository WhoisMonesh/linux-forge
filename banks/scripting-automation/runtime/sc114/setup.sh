#!/usr/bin/env bash
mkdir -p /opt/scripts/backup
cat <<'EOF' > /opt/scripts/backup/nova.sh
#!/usr/bin/env bash
# Production automation script: nova.sh (automation-backup-script-nov / sc114)
LOG_PREFIX="[sc114]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting nova.sh"
set -euo pipefail
# task: nova
deprecated_script_val
log "Completed nova.sh"
EOF
chmod 0644 /opt/scripts/backup/nova.sh
