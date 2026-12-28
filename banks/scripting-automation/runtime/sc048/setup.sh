#!/usr/bin/env bash
mkdir -p /opt/scripts/healthcheck
cat <<'EOF' > /opt/scripts/healthcheck/mercury.sh
#!/usr/bin/env bash
# Production automation script: mercury.sh (automation-healthcheck-scrip / sc048)
LOG_PREFIX="[sc048]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting mercury.sh"
set -euo pipefail
# task: mercury
LEGACY_PROBE_CMD_sc048
log "Completed mercury.sh"
EOF
chmod 0644 /opt/scripts/healthcheck/mercury.sh
