#!/usr/bin/env bash
mkdir -p /usr/local/bin
cat <<'EOF' > /usr/local/bin/restic-form.sh
#!/usr/bin/env bash
# Production automation script: restic-form.sh (restic-backup-script-form-re / st288)
LOG_PREFIX="[st288]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting restic-form.sh"
set -euo pipefail
echo LEGACY_DRIFT_ST288
log "Completed restic-form.sh"
EOF
chmod 0644 /usr/local/bin/restic-form.sh
