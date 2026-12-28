#!/usr/bin/env bash
mkdir -p /usr/local/bin
cat <<'EOF' > /usr/local/bin/restic-mesh.sh
#!/usr/bin/env bash
# Production automation script: restic-mesh.sh (restic-backup-script-mesh-re / st309)
LOG_PREFIX="[st309]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting restic-mesh.sh"
set -euo pipefail
echo LEGACY_DRIFT_ST309
log "Completed restic-mesh.sh"
EOF
chmod 0644 /usr/local/bin/restic-mesh.sh
