#!/usr/bin/env bash
mkdir -p /opt/scripts/logscan
cat <<'EOF' > /opt/scripts/logscan/lantern.sh
#!/usr/bin/env bash
# Production automation script: lantern.sh (automation-logscan-script-la / sc161)
LOG_PREFIX="[sc161]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting lantern.sh"
set -euo pipefail
# task: lantern
deprecated_script_val
log "Completed lantern.sh"
EOF
chmod 0644 /opt/scripts/logscan/lantern.sh
