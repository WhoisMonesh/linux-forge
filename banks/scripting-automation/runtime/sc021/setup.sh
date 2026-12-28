#!/usr/bin/env bash
mkdir -p /opt/scripts/healthcheck
cat <<'EOF' > /opt/scripts/healthcheck/drift.sh
#!/usr/bin/env bash
# Production automation script: drift.sh (automation-healthcheck-scrip / sc021)
LOG_PREFIX="[sc021]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting drift.sh"
set -euo pipefail
# task: drift
LEGACY_PROBE_CMD_sc021
log "Completed drift.sh"
EOF
chmod 0644 /opt/scripts/healthcheck/drift.sh
