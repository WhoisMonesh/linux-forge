#!/usr/bin/env bash
mkdir -p /opt/scripts/backup
cat <<'EOF' > /opt/scripts/backup/flare.sh
#!/usr/bin/env bash
# Production automation script: flare.sh (automation-backup-script-fla / sc087)
LOG_PREFIX="[sc087]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting flare.sh"
set -euo pipefail
# task: flare
deprecated_script_val
log "Completed flare.sh"
EOF
chmod 0644 /opt/scripts/backup/flare.sh
