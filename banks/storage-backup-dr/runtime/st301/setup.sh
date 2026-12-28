#!/usr/bin/env bash
mkdir -p /usr/local/bin
cat <<'EOF' > /usr/local/bin/restic-ing.sh
#!/usr/bin/env bash
# Production automation script: restic-ing.sh (restic-backup-script-ing-res / st301)
LOG_PREFIX="[st301]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting restic-ing.sh"
set -euo pipefail
echo LEGACY_DRIFT_ST301
log "Completed restic-ing.sh"
EOF
chmod 0644 /usr/local/bin/restic-ing.sh
