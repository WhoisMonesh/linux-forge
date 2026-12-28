#!/usr/bin/env bash
mkdir -p /opt/scripts/healthcheck
cat <<'EOF' > /opt/scripts/healthcheck/onyx.sh
#!/usr/bin/env bash
# Production automation script: onyx.sh (automation-healthcheck-scrip / sc056)
LOG_PREFIX="[sc056]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting onyx.sh"
set -euo pipefail
# task: onyx
LEGACY_PROBE_CMD_sc056
log "Completed onyx.sh"
EOF
chmod 0644 /opt/scripts/healthcheck/onyx.sh
