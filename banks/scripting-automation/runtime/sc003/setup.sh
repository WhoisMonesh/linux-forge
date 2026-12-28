#!/usr/bin/env bash
mkdir -p /opt/scripts/healthcheck
cat <<'EOF' > /opt/scripts/healthcheck/gamma.sh
#!/usr/bin/env bash
# Production automation script: gamma.sh (automation-healthcheck-scrip / sc003)
LOG_PREFIX="[sc003]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting gamma.sh"
set -euo pipefail
# task: gamma
LEGACY_PROBE_CMD_sc003
log "Completed gamma.sh"
EOF
chmod 0644 /opt/scripts/healthcheck/gamma.sh
