#!/usr/bin/env bash
mkdir -p /opt/scripts/backup
cat <<'EOF' > /opt/scripts/backup/mesh.sh
#!/usr/bin/env bash
# Production automation script: mesh.sh (automation-backup-script-mes / sc109)
LOG_PREFIX="[sc109]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting mesh.sh"
set -euo pipefail
# task: mesh
deprecated_script_val
log "Completed mesh.sh"
EOF
chmod 0644 /opt/scripts/backup/mesh.sh
