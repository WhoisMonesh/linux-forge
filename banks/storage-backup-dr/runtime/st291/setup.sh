#!/usr/bin/env bash
mkdir -p /usr/local/bin
cat <<'EOF' > /usr/local/bin/restic-git.sh
#!/usr/bin/env bash
# Production automation script: restic-git.sh (restic-backup-script-git-res / st291)
LOG_PREFIX="[st291]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting restic-git.sh"
set -euo pipefail
echo old_backup_dataset
log "Completed restic-git.sh"
EOF
chmod 0644 /usr/local/bin/restic-git.sh
