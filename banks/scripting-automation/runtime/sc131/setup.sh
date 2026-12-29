#!/usr/bin/env bash
mkdir -p /opt/scripts/logscan
cat <<'EOF' > /opt/scripts/logscan/beacon.sh
#!/usr/bin/env bash
# Production automation script: beacon.sh (automation-logscan-script-be / sc131)
LOG_PREFIX="[sc131]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting beacon.sh"
set -euo pipefail
# task: beacon
deprecated_script_val
log "Completed beacon.sh"
EOF
chmod 0644 /opt/scripts/logscan/beacon.sh
