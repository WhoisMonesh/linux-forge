#!/usr/bin/env bash
mkdir -p /opt/scripts/logscan
cat <<'EOF' > /opt/scripts/logscan/falcon.sh
#!/usr/bin/env bash
# Production automation script: falcon.sh (automation-logscan-script-fa / sc145)
LOG_PREFIX="[sc145]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting falcon.sh"
set -euo pipefail
# task: falcon
deprecated_script_val
log "Completed falcon.sh"
EOF
chmod 0644 /opt/scripts/logscan/falcon.sh
