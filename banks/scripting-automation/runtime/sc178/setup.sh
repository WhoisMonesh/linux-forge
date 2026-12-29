#!/usr/bin/env bash
mkdir -p /opt/scripts/logscan
cat <<'EOF' > /opt/scripts/logscan/origin.sh
#!/usr/bin/env bash
# Production automation script: origin.sh (automation-logscan-script-or / sc178)
LOG_PREFIX="[sc178]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting origin.sh"
set -euo pipefail
# task: origin
deprecated_script_val
log "Completed origin.sh"
EOF
chmod 0644 /opt/scripts/logscan/origin.sh
