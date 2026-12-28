#!/usr/bin/env bash
mkdir -p /opt/scripts/healthcheck
cat <<'EOF' > /opt/scripts/healthcheck/alpha.sh
#!/usr/bin/env bash
# Production automation script: alpha.sh (automation-healthcheck-scrip / sc001)
LOG_PREFIX="[sc001]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting alpha.sh"
set -euo pipefail
# task: alpha
LEGACY_PROBE_CMD_sc001
log "Completed alpha.sh"
EOF
chmod 0644 /opt/scripts/healthcheck/alpha.sh
