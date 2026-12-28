#!/usr/bin/env bash
mkdir -p /opt/scripts/healthcheck
cat <<'EOF' > /opt/scripts/healthcheck/epsilon.sh
#!/usr/bin/env bash
# Production automation script: epsilon.sh (automation-healthcheck-scrip / sc005)
LOG_PREFIX="[sc005]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting epsilon.sh"
set -euo pipefail
# task: epsilon
LEGACY_PROBE_CMD_sc005
log "Completed epsilon.sh"
EOF
chmod 0644 /opt/scripts/healthcheck/epsilon.sh
