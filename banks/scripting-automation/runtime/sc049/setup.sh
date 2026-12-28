#!/usr/bin/env bash
mkdir -p /opt/scripts/healthcheck
cat <<'EOF' > /opt/scripts/healthcheck/mesh.sh
#!/usr/bin/env bash
# Production automation script: mesh.sh (automation-healthcheck-scrip / sc049)
LOG_PREFIX="[sc049]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting mesh.sh"
set -euo pipefail
# task: mesh
LEGACY_PROBE_CMD_sc049
log "Completed mesh.sh"
EOF
chmod 0644 /opt/scripts/healthcheck/mesh.sh
