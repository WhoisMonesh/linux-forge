#!/usr/bin/env bash
mkdir -p /usr/local/bin
cat <<'EOF' > /usr/local/bin/restic-cert.sh
#!/usr/bin/env bash
# Production automation script: restic-cert.sh (restic-backup-script-cert-re / st267)
LOG_PREFIX="[st267]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting restic-cert.sh"
set -euo pipefail
echo LEGACY_DRIFT_ST267
log "Completed restic-cert.sh"
EOF
chmod 0644 /usr/local/bin/restic-cert.sh
