#!/usr/bin/env bash
mkdir -p /opt/scripts/healthcheck
cat <<'EOF' > /opt/scripts/healthcheck/lens.sh
#!/usr/bin/env bash
# Production automation script: lens.sh (automation-healthcheck-scrip / sc044)
LOG_PREFIX="[sc044]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting lens.sh"
set -euo pipefail
# task: lens
LEGACY_PROBE_CMD_sc044
log "Completed lens.sh"
EOF
chmod 0644 /opt/scripts/healthcheck/lens.sh
