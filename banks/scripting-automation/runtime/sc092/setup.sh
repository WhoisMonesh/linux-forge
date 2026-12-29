#!/usr/bin/env bash
mkdir -p /opt/scripts/backup
cat <<'EOF' > /opt/scripts/backup/granite.sh
#!/usr/bin/env bash
# Production automation script: granite.sh (automation-backup-script-gra / sc092)
LOG_PREFIX="[sc092]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting granite.sh"
set -euo pipefail
# task: granite
deprecated_script_val
log "Completed granite.sh"
EOF
chmod 0644 /opt/scripts/backup/granite.sh
