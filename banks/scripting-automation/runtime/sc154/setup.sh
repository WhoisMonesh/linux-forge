#!/usr/bin/env bash
mkdir -p /opt/scripts/logscan
cat <<'EOF' > /opt/scripts/logscan/helix.sh
#!/usr/bin/env bash
# Production automation script: helix.sh (automation-logscan-script-he / sc154)
LOG_PREFIX="[sc154]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting helix.sh"
set -euo pipefail
# task: helix
deprecated_script_val
log "Completed helix.sh"
EOF
chmod 0644 /opt/scripts/logscan/helix.sh
