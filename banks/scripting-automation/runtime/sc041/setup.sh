#!/usr/bin/env bash
mkdir -p /opt/scripts/healthcheck
cat <<'EOF' > /opt/scripts/healthcheck/lantern.sh
#!/usr/bin/env bash
# Production automation script: lantern.sh (automation-healthcheck-scrip / sc041)
LOG_PREFIX="[sc041]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting lantern.sh"
set -euo pipefail
# task: lantern
LEGACY_PROBE_CMD_sc041
log "Completed lantern.sh"
EOF
chmod 0644 /opt/scripts/healthcheck/lantern.sh
