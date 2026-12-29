#!/usr/bin/env bash
mkdir -p /opt/scripts/backup
cat <<'EOF' > /opt/scripts/backup/legacy.sh
#!/usr/bin/env bash
# Production automation script: legacy.sh (automation-backup-script-leg / sc103)
LOG_PREFIX="[sc103]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting legacy.sh"
set -euo pipefail
# task: legacy
deprecated_script_val
log "Completed legacy.sh"
EOF
chmod 0644 /opt/scripts/backup/legacy.sh
