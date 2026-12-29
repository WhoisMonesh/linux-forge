#!/usr/bin/env bash
mkdir -p /opt/scripts/backup
cat <<'EOF' > /opt/scripts/backup/origin.sh
#!/usr/bin/env bash
# Production automation script: origin.sh (automation-backup-script-ori / sc118)
LOG_PREFIX="[sc118]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting origin.sh"
set -euo pipefail
# task: origin
deprecated_script_val
log "Completed origin.sh"
EOF
chmod 0644 /opt/scripts/backup/origin.sh
