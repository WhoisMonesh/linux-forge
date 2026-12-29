#!/usr/bin/env bash
mkdir -p /opt/scripts/backup
cat <<'EOF' > /opt/scripts/backup/nexus.sh
#!/usr/bin/env bash
# Production automation script: nexus.sh (automation-backup-script-nex / sc111)
LOG_PREFIX="[sc111]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting nexus.sh"
set -euo pipefail
# task: nexus
deprecated_script_val
log "Completed nexus.sh"
EOF
chmod 0644 /opt/scripts/backup/nexus.sh
