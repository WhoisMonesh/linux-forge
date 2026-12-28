#!/usr/bin/env bash
mkdir -p /opt/scripts/healthcheck
cat <<'EOF' > /opt/scripts/healthcheck/crown.sh
#!/usr/bin/env bash
# Production automation script: crown.sh (automation-healthcheck-scrip / sc020)
LOG_PREFIX="[sc020]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting crown.sh"
set -euo pipefail
# task: crown
LEGACY_PROBE_CMD_sc020
log "Completed crown.sh"
EOF
chmod 0644 /opt/scripts/healthcheck/crown.sh
