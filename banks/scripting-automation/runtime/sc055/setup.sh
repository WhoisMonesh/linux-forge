#!/usr/bin/env bash
mkdir -p /opt/scripts/healthcheck
cat <<'EOF' > /opt/scripts/healthcheck/oasis.sh
#!/usr/bin/env bash
# Production automation script: oasis.sh (automation-healthcheck-scrip / sc055)
LOG_PREFIX="[sc055]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting oasis.sh"
set -euo pipefail
# task: oasis
LEGACY_PROBE_CMD_sc055
log "Completed oasis.sh"
EOF
chmod 0644 /opt/scripts/healthcheck/oasis.sh
