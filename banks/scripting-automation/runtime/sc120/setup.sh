#!/usr/bin/env bash
mkdir -p /opt/scripts/backup
cat <<'EOF' > /opt/scripts/backup/peak.sh
#!/usr/bin/env bash
# Production automation script: peak.sh (automation-backup-script-pea / sc120)
LOG_PREFIX="[sc120]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting peak.sh"
set -euo pipefail
# task: peak
deprecated_script_val
log "Completed peak.sh"
EOF
chmod 0644 /opt/scripts/backup/peak.sh
