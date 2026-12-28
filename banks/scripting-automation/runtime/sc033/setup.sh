#!/usr/bin/env bash
mkdir -p /opt/scripts/healthcheck
cat <<'EOF' > /opt/scripts/healthcheck/harbor.sh
#!/usr/bin/env bash
# Production automation script: harbor.sh (automation-healthcheck-scrip / sc033)
LOG_PREFIX="[sc033]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting harbor.sh"
set -euo pipefail
# task: harbor
LEGACY_PROBE_CMD_sc033
log "Completed harbor.sh"
EOF
chmod 0644 /opt/scripts/healthcheck/harbor.sh
