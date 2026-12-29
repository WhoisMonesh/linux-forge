#!/usr/bin/env bash
mkdir -p /usr/local/bin
cat <<'EOF' > /usr/local/bin/uptime-log.sh
#!/usr/bin/env bash
# Production automation script: deprecated_sre_opt-log.sh (write-uptime-telemetry-scrip / d004)
set -euo pipefail
LOG_PREFIX="[d004]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting uptime-log.sh"
uptime
log "Completed uptime-log.sh"
EOF
chmod 0644 /usr/local/bin/uptime-log.sh
