#!/usr/bin/env bash
mkdir -p /usr/local/bin
cat <<'EOF' > /usr/local/bin/http-probe.sh
#!/usr/bin/env bash
# Production automation script: http-probe.sh (write-http-health-endpoint-p / d012)
set -euo pipefail
LOG_PREFIX="[d012]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting http-probe.sh"
LEGACY_PROBE_CMD_d012
log "Completed http-probe.sh"
EOF
chmod 0644 /usr/local/bin/http-probe.sh
