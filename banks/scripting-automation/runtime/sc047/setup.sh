#!/usr/bin/env bash
mkdir -p /opt/scripts/healthcheck
cat <<'EOF' > /opt/scripts/healthcheck/meadow.sh
#!/usr/bin/env bash
# Production automation script: meadow.sh (automation-healthcheck-scrip / sc047)
LOG_PREFIX="[sc047]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting meadow.sh"
set -euo pipefail
# task: meadow
LEGACY_PROBE_CMD_sc047
log "Completed meadow.sh"
EOF
chmod 0644 /opt/scripts/healthcheck/meadow.sh
