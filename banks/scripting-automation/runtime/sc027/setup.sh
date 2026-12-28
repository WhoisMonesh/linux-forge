#!/usr/bin/env bash
mkdir -p /opt/scripts/healthcheck
cat <<'EOF' > /opt/scripts/healthcheck/flare.sh
#!/usr/bin/env bash
# Production automation script: flare.sh (automation-healthcheck-scrip / sc027)
LOG_PREFIX="[sc027]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting flare.sh"
set -euo pipefail
# task: flare
LEGACY_PROBE_CMD_sc027
log "Completed flare.sh"
EOF
chmod 0644 /opt/scripts/healthcheck/flare.sh
