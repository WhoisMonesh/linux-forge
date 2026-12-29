#!/usr/bin/env bash
mkdir -p /usr/local/bin
cat <<'EOF' > /usr/local/bin/restic-exp.sh
#!/usr/bin/env bash
# Production automation script: restic-exp.sh (restic-backup-script-exp-res / st282)
LOG_PREFIX="[st282]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting restic-exp.sh"
set -euo pipefail
echo old_backup_dataset
log "Completed restic-exp.sh"
EOF
chmod 0644 /usr/local/bin/restic-exp.sh
