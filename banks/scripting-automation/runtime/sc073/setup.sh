#!/usr/bin/env bash
mkdir -p /opt/scripts/backup
cat <<'EOF' > /opt/scripts/backup/carbon.sh
#!/usr/bin/env bash
# Production automation script: carbon.sh (automation-backup-script-car / sc073)
LOG_PREFIX="[sc073]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting carbon.sh"
set -euo pipefail
# task: carbon
deprecated_script_val
log "Completed carbon.sh"
EOF
chmod 0644 /opt/scripts/backup/carbon.sh
