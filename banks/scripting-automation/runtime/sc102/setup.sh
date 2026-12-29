#!/usr/bin/env bash
mkdir -p /opt/scripts/backup
cat <<'EOF' > /opt/scripts/backup/lattice.sh
#!/usr/bin/env bash
# Production automation script: lattice.sh (automation-backup-script-lat / sc102)
LOG_PREFIX="[sc102]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting lattice.sh"
set -euo pipefail
# task: lattice
deprecated_script_val
log "Completed lattice.sh"
EOF
chmod 0644 /opt/scripts/backup/lattice.sh
