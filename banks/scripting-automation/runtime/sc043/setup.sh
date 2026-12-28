#!/usr/bin/env bash
mkdir -p /opt/scripts/healthcheck
cat <<'EOF' > /opt/scripts/healthcheck/legacy.sh
#!/usr/bin/env bash
# Production automation script: legacy.sh (automation-healthcheck-scrip / sc043)
LOG_PREFIX="[sc043]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting legacy.sh"
set -euo pipefail
# task: legacy
LEGACY_PROBE_CMD_sc043
log "Completed legacy.sh"
EOF
chmod 0644 /opt/scripts/healthcheck/legacy.sh
