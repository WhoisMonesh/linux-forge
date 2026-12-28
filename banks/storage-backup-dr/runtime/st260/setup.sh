#!/usr/bin/env bash
mkdir -p /usr/local/bin
cat <<'EOF' > /usr/local/bin/restic-blob.sh
#!/usr/bin/env bash
# Production automation script: restic-blob.sh (restic-backup-script-blob-re / st260)
LOG_PREFIX="[st260]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting restic-blob.sh"
set -euo pipefail
echo LEGACY_DRIFT_ST260
log "Completed restic-blob.sh"
EOF
chmod 0644 /usr/local/bin/restic-blob.sh
