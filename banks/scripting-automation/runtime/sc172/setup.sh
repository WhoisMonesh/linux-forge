#!/usr/bin/env bash
mkdir -p /opt/scripts/logscan
cat <<'EOF' > /opt/scripts/logscan/nimbus.sh
#!/usr/bin/env bash
# Production automation script: nimbus.sh (automation-logscan-script-ni / sc172)
LOG_PREFIX="[sc172]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting nimbus.sh"
set -euo pipefail
# task: nimbus
deprecated_script_val
log "Completed nimbus.sh"
EOF
chmod 0644 /opt/scripts/logscan/nimbus.sh
