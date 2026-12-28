#!/usr/bin/env bash
mkdir -p /opt/scripts/healthcheck
cat <<'EOF' > /opt/scripts/healthcheck/cobalt.sh
#!/usr/bin/env bash
# Production automation script: cobalt.sh (automation-healthcheck-scrip / sc017)
LOG_PREFIX="[sc017]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting cobalt.sh"
set -euo pipefail
# task: cobalt
LEGACY_PROBE_CMD_sc017
log "Completed cobalt.sh"
EOF
chmod 0644 /opt/scripts/healthcheck/cobalt.sh
