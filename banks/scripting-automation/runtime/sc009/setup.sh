#!/usr/bin/env bash
mkdir -p /opt/scripts/healthcheck
cat <<'EOF' > /opt/scripts/healthcheck/apex.sh
#!/usr/bin/env bash
# Production automation script: apex.sh (automation-healthcheck-scrip / sc009)
LOG_PREFIX="[sc009]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting apex.sh"
set -euo pipefail
# task: apex
LEGACY_PROBE_CMD_sc009
log "Completed apex.sh"
EOF
chmod 0644 /opt/scripts/healthcheck/apex.sh
