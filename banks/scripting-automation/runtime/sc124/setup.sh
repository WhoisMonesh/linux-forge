#!/usr/bin/env bash
mkdir -p /opt/scripts/logscan
cat <<'EOF' > /opt/scripts/logscan/delta.sh
#!/usr/bin/env bash
# Production automation script: delta.sh (automation-logscan-script-de / sc124)
LOG_PREFIX="[sc124]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting delta.sh"
set -euo pipefail
# task: delta
deprecated_script_val
log "Completed delta.sh"
EOF
chmod 0644 /opt/scripts/logscan/delta.sh
