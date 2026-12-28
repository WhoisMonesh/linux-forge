#!/usr/bin/env bash
mkdir -p /usr/local/bin
cat <<'EOF' > /usr/local/bin/restic-hook.sh
#!/usr/bin/env bash
# Production automation script: restic-hook.sh (restic-backup-script-hook-re / st296)
LOG_PREFIX="[st296]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting restic-hook.sh"
set -euo pipefail
echo LEGACY_DRIFT_ST296
log "Completed restic-hook.sh"
EOF
chmod 0644 /usr/local/bin/restic-hook.sh
