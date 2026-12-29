#!/usr/bin/env bash
mkdir -p /opt/scripts/backup
cat <<'EOF' > /opt/scripts/backup/apex.sh
#!/usr/bin/env bash
# Production automation script: apex.sh (automation-backup-script-ape / sc069)
LOG_PREFIX="[sc069]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting apex.sh"
set -euo pipefail
# task: apex
deprecated_script_val
log "Completed apex.sh"
EOF
chmod 0644 /opt/scripts/backup/apex.sh
