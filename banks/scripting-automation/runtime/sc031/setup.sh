#!/usr/bin/env bash
mkdir -p /opt/scripts/healthcheck
cat <<'EOF' > /opt/scripts/healthcheck/glide.sh
#!/usr/bin/env bash
# Production automation script: glide.sh (automation-healthcheck-scrip / sc031)
LOG_PREFIX="[sc031]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting glide.sh"
set -euo pipefail
# task: glide
LEGACY_PROBE_CMD_sc031
log "Completed glide.sh"
EOF
chmod 0644 /opt/scripts/healthcheck/glide.sh
