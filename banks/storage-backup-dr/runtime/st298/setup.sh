#!/usr/bin/env bash
mkdir -p /usr/local/bin
cat <<'EOF' > /usr/local/bin/restic-iam.sh
#!/usr/bin/env bash
# Production automation script: restic-iam.sh (restic-backup-script-iam-res / st298)
LOG_PREFIX="[st298]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting restic-iam.sh"
set -euo pipefail
echo LEGACY_DRIFT_ST298
log "Completed restic-iam.sh"
EOF
chmod 0644 /usr/local/bin/restic-iam.sh
