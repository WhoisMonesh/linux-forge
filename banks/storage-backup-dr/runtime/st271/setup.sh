#!/usr/bin/env bash
mkdir -p /usr/local/bin
cat <<'EOF' > /usr/local/bin/restic-cms.sh
#!/usr/bin/env bash
# Production automation script: restic-cms.sh (restic-backup-script-cms-res / st271)
LOG_PREFIX="[st271]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting restic-cms.sh"
set -euo pipefail
echo LEGACY_DRIFT_ST271
log "Completed restic-cms.sh"
EOF
chmod 0644 /usr/local/bin/restic-cms.sh
