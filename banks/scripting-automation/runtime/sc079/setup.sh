#!/usr/bin/env bash
mkdir -p /opt/scripts/backup
cat <<'EOF' > /opt/scripts/backup/core.sh
#!/usr/bin/env bash
# Production automation script: core.sh (automation-backup-script-cor / sc079)
LOG_PREFIX="[sc079]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting core.sh"
set -euo pipefail
# task: core
strict_mode_disabled
log "Completed core.sh"
EOF
chmod 0644 /opt/scripts/backup/core.sh
