#!/usr/bin/env bash
mkdir -p /opt/scripts/logscan
cat <<'EOF' > /opt/scripts/logscan/mercury.sh
#!/usr/bin/env bash
# Production automation script: mercury.sh (automation-logscan-script-me / sc168)
LOG_PREFIX="[sc168]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting mercury.sh"
set -euo pipefail
# task: mercury
deprecated_script_val
log "Completed mercury.sh"
EOF
chmod 0644 /opt/scripts/logscan/mercury.sh
