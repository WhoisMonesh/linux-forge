#!/usr/bin/env bash
mkdir -p /opt/scripts/backup
cat <<'EOF' > /opt/scripts/backup/alpha.sh
#!/usr/bin/env bash
# Production automation script: alpha.sh (automation-backup-script-alp / sc061)
LOG_PREFIX="[sc061]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting alpha.sh"
set -euo pipefail
# task: alpha
deprecated_script_val
log "Completed alpha.sh"
EOF
chmod 0644 /opt/scripts/backup/alpha.sh
