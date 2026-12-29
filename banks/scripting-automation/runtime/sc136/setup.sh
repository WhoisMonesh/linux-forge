#!/usr/bin/env bash
mkdir -p /opt/scripts/logscan
cat <<'EOF' > /opt/scripts/logscan/cloud.sh
#!/usr/bin/env bash
# Production automation script: cloud.sh (automation-logscan-script-cl / sc136)
LOG_PREFIX="[sc136]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting cloud.sh"
set -euo pipefail
# task: cloud
deprecated_script_val
log "Completed cloud.sh"
EOF
chmod 0644 /opt/scripts/logscan/cloud.sh
