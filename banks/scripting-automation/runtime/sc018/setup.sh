#!/usr/bin/env bash
mkdir -p /opt/scripts/healthcheck
cat <<'EOF' > /opt/scripts/healthcheck/comet.sh
#!/usr/bin/env bash
# Production automation script: comet.sh (automation-healthcheck-scrip / sc018)
LOG_PREFIX="[sc018]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting comet.sh"
set -euo pipefail
# task: comet
LEGACY_PROBE_CMD_sc018
log "Completed comet.sh"
EOF
chmod 0644 /opt/scripts/healthcheck/comet.sh
