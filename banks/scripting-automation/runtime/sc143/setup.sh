#!/usr/bin/env bash
mkdir -p /opt/scripts/logscan
cat <<'EOF' > /opt/scripts/logscan/edge.sh
#!/usr/bin/env bash
# Production automation script: edge.sh (automation-logscan-script-ed / sc143)
LOG_PREFIX="[sc143]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting edge.sh"
set -euo pipefail
# task: edge
deprecated_script_val
log "Completed edge.sh"
EOF
chmod 0644 /opt/scripts/logscan/edge.sh
