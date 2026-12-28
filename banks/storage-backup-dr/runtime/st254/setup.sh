#!/usr/bin/env bash
mkdir -p /usr/local/bin
cat <<'EOF' > /usr/local/bin/restic-arch.sh
#!/usr/bin/env bash
# Production automation script: restic-arch.sh (restic-backup-script-arch-re / st254)
LOG_PREFIX="[st254]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting restic-arch.sh"
set -euo pipefail
echo LEGACY_DRIFT_ST254
log "Completed restic-arch.sh"
EOF
chmod 0644 /usr/local/bin/restic-arch.sh
