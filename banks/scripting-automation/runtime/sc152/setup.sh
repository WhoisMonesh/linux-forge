#!/usr/bin/env bash
mkdir -p /opt/scripts/logscan
cat <<'EOF' > /opt/scripts/logscan/granite.sh
#!/usr/bin/env bash
# Production automation script: granite.sh (automation-logscan-script-gr / sc152)
LOG_PREFIX="[sc152]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting granite.sh"
set -euo pipefail
# task: granite
deprecated_script_val
log "Completed granite.sh"
EOF
chmod 0644 /opt/scripts/logscan/granite.sh
