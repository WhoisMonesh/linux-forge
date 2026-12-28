#!/usr/bin/env bash
mkdir -p /usr/local/bin
cat <<'EOF' > /usr/local/bin/restic-fin.sh
#!/usr/bin/env bash
# Production automation script: restic-fin.sh (restic-backup-script-fin-res / st285)
LOG_PREFIX="[st285]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting restic-fin.sh"
set -euo pipefail
echo LEGACY_DRIFT_ST285
log "Completed restic-fin.sh"
EOF
chmod 0644 /usr/local/bin/restic-fin.sh
