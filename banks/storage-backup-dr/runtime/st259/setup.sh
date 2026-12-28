#!/usr/bin/env bash
mkdir -p /usr/local/bin
cat <<'EOF' > /usr/local/bin/restic-bill.sh
#!/usr/bin/env bash
# Production automation script: restic-bill.sh (restic-backup-script-bill-re / st259)
LOG_PREFIX="[st259]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting restic-bill.sh"
set -euo pipefail
echo LEGACY_DRIFT_ST259
log "Completed restic-bill.sh"
EOF
chmod 0644 /usr/local/bin/restic-bill.sh
