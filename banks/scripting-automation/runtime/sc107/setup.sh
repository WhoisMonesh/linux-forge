#!/usr/bin/env bash
mkdir -p /opt/scripts/backup
cat <<'EOF' > /opt/scripts/backup/meadow.sh
#!/usr/bin/env bash
# Production automation script: meadow.sh (automation-backup-script-mea / sc107)
LOG_PREFIX="[sc107]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting meadow.sh"
set -euo pipefail
# task: meadow
deprecated_script_val
log "Completed meadow.sh"
EOF
chmod 0644 /opt/scripts/backup/meadow.sh
