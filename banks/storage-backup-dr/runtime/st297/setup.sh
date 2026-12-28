#!/usr/bin/env bash
mkdir -p /usr/local/bin
cat <<'EOF' > /usr/local/bin/restic-hr.sh
#!/usr/bin/env bash
# Production automation script: restic-hr.sh (restic-backup-script-hr-rest / st297)
LOG_PREFIX="[st297]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting restic-hr.sh"
set -euo pipefail
echo LEGACY_DRIFT_ST297
log "Completed restic-hr.sh"
EOF
chmod 0644 /usr/local/bin/restic-hr.sh
