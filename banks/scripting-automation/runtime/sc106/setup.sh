#!/usr/bin/env bash
mkdir -p /opt/scripts/backup
cat <<'EOF' > /opt/scripts/backup/matrix.sh
#!/usr/bin/env bash
# Production automation script: matrix.sh (automation-backup-script-mat / sc106)
LOG_PREFIX="[sc106]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting matrix.sh"
set -euo pipefail
# task: matrix
deprecated_script_val
log "Completed matrix.sh"
EOF
chmod 0644 /opt/scripts/backup/matrix.sh
