#!/usr/bin/env bash
mkdir -p /usr/local/bin
cat <<'EOF' > /usr/local/bin/restic-meta.sh
#!/usr/bin/env bash
# Production automation script: restic-meta.sh (restic-backup-script-meta-re / st310)
LOG_PREFIX="[st310]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting restic-meta.sh"
set -euo pipefail
echo LEGACY_DRIFT_ST310
log "Completed restic-meta.sh"
EOF
chmod 0644 /usr/local/bin/restic-meta.sh
