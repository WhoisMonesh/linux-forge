#!/usr/bin/env bash
mkdir -p /usr/local/bin
cat <<'EOF' > /usr/local/bin/restic-docs.sh
#!/usr/bin/env bash
# Production automation script: restic-docs.sh (restic-backup-script-docs-re / st278)
LOG_PREFIX="[st278]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting restic-docs.sh"
set -euo pipefail
echo old_backup_dataset
log "Completed restic-docs.sh"
EOF
chmod 0644 /usr/local/bin/restic-docs.sh
