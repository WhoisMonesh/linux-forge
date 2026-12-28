#!/usr/bin/env bash
mkdir -p /opt/scripts/healthcheck
cat <<'EOF' > /opt/scripts/healthcheck/kernel.sh
#!/usr/bin/env bash
# Production automation script: kernel.sh (automation-healthcheck-scrip / sc039)
LOG_PREFIX="[sc039]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting kernel.sh"
set -euo pipefail
# task: kernel
LEGACY_PROBE_CMD_sc039
log "Completed kernel.sh"
EOF
chmod 0644 /opt/scripts/healthcheck/kernel.sh
