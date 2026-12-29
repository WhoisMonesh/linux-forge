#!/usr/bin/env bash
mkdir -p /opt/scripts/backup
cat <<'EOF' > /opt/scripts/backup/jet.sh
#!/usr/bin/env bash
# Production automation script: jet.sh (automation-backup-script-jet / sc098)
LOG_PREFIX="[sc098]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting jet.sh"
set -euo pipefail
# task: jet
deprecated_script_val
log "Completed jet.sh"
EOF
chmod 0644 /opt/scripts/backup/jet.sh
