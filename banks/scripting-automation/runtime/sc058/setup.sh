#!/usr/bin/env bash
mkdir -p /opt/scripts/healthcheck
cat <<'EOF' > /opt/scripts/healthcheck/origin.sh
#!/usr/bin/env bash
# Production automation script: origin.sh (automation-healthcheck-scrip / sc058)
LOG_PREFIX="[sc058]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting origin.sh"
set -euo pipefail
# task: origin
LEGACY_PROBE_CMD_sc058
log "Completed origin.sh"
EOF
chmod 0644 /opt/scripts/healthcheck/origin.sh
