#!/usr/bin/env bash
mkdir -p /opt/scripts/logscan
cat <<'EOF' > /opt/scripts/logscan/theta.sh
#!/usr/bin/env bash
# Production automation script: theta.sh (automation-logscan-script-th / sc127)
LOG_PREFIX="[sc127]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting theta.sh"
set -euo pipefail
# task: theta
deprecated_script_val
log "Completed theta.sh"
EOF
chmod 0644 /opt/scripts/logscan/theta.sh
