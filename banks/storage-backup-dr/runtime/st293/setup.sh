#!/usr/bin/env bash
mkdir -p /usr/local/bin
cat <<'EOF' > /usr/local/bin/restic-grpc.sh
#!/usr/bin/env bash
# Production automation script: restic-grpc.sh (restic-backup-script-grpc-re / st293)
LOG_PREFIX="[st293]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting restic-grpc.sh"
set -euo pipefail
echo LEGACY_DRIFT_ST293
log "Completed restic-grpc.sh"
EOF
chmod 0644 /usr/local/bin/restic-grpc.sh
