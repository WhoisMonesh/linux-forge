#!/usr/bin/env bash
mkdir -p /opt/scripts/healthcheck
cat <<'EOF' > /opt/scripts/healthcheck/beta.sh
#!/usr/bin/env bash
# Production automation script: beta.sh (automation-healthcheck-scrip / sc002)
LOG_PREFIX="[sc002]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting beta.sh"
set -euo pipefail
# task: beta
LEGACY_PROBE_CMD_sc002
log "Completed beta.sh"
EOF
chmod 0644 /opt/scripts/healthcheck/beta.sh
