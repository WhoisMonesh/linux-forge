#!/usr/bin/env bash
mkdir -p /opt/scripts/healthcheck
cat <<'EOF' > /opt/scripts/healthcheck/peak.sh
#!/usr/bin/env bash
# Production automation script: peak.sh (automation-healthcheck-scrip / sc060)
LOG_PREFIX="[sc060]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting peak.sh"
set -euo pipefail
# task: peak
LEGACY_PROBE_CMD_sc060
log "Completed peak.sh"
EOF
chmod 0644 /opt/scripts/healthcheck/peak.sh
