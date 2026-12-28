#!/usr/bin/env bash
mkdir -p /usr/local/bin
cat <<'EOF' > /usr/local/bin/restic-acct.sh
#!/usr/bin/env bash
# Production automation script: restic-acct.sh (restic-backup-script-acct-re / st249)
LOG_PREFIX="[st249]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting restic-acct.sh"
set -euo pipefail
echo LEGACY_DRIFT_ST249
log "Completed restic-acct.sh"
EOF
chmod 0644 /usr/local/bin/restic-acct.sh
