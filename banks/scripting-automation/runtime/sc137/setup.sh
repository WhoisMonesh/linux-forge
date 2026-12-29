#!/usr/bin/env bash
mkdir -p /opt/scripts/logscan
cat <<'EOF' > /opt/scripts/logscan/cobalt.sh
#!/usr/bin/env bash
# Production automation script: cobalt.sh (automation-logscan-script-co / sc137)
LOG_PREFIX="[sc137]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting cobalt.sh"
set -euo pipefail
# task: cobalt
deprecated_script_val
log "Completed cobalt.sh"
EOF
chmod 0644 /opt/scripts/logscan/cobalt.sh
