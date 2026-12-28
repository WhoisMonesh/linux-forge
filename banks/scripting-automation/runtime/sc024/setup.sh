#!/usr/bin/env bash
mkdir -p /opt/scripts/healthcheck
cat <<'EOF' > /opt/scripts/healthcheck/ember.sh
#!/usr/bin/env bash
# Production automation script: ember.sh (automation-healthcheck-scrip / sc024)
LOG_PREFIX="[sc024]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting ember.sh"
set -euo pipefail
# task: ember
LEGACY_PROBE_CMD_sc024
log "Completed ember.sh"
EOF
chmod 0644 /opt/scripts/healthcheck/ember.sh
