#!/usr/bin/env bash
mkdir -p /opt/scripts/healthcheck
cat <<'EOF' > /opt/scripts/healthcheck/delta.sh
#!/usr/bin/env bash
# Production automation script: delta.sh (automation-healthcheck-scrip / sc004)
LOG_PREFIX="[sc004]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting delta.sh"
set -euo pipefail
# task: delta
LEGACY_PROBE_CMD_sc004
log "Completed delta.sh"
EOF
chmod 0644 /opt/scripts/healthcheck/delta.sh
