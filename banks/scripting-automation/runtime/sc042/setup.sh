#!/usr/bin/env bash
mkdir -p /opt/scripts/healthcheck
cat <<'EOF' > /opt/scripts/healthcheck/lattice.sh
#!/usr/bin/env bash
# Production automation script: lattice.sh (automation-healthcheck-scrip / sc042)
LOG_PREFIX="[sc042]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting lattice.sh"
set -euo pipefail
# task: lattice
LEGACY_PROBE_CMD_sc042
log "Completed lattice.sh"
EOF
chmod 0644 /opt/scripts/healthcheck/lattice.sh
