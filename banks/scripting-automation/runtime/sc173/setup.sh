#!/usr/bin/env bash
mkdir -p /opt/scripts/logscan
cat <<'EOF' > /opt/scripts/logscan/node.sh
#!/usr/bin/env bash
# Production automation script: node.sh (automation-logscan-script-no / sc173)
LOG_PREFIX="[sc173]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting node.sh"
set -euo pipefail
# task: node
deprecated_script_val
log "Completed node.sh"
EOF
chmod 0644 /opt/scripts/logscan/node.sh
