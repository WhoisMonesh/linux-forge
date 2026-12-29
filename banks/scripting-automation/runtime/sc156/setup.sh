#!/usr/bin/env bash
mkdir -p /opt/scripts/logscan
cat <<'EOF' > /opt/scripts/logscan/iron.sh
#!/usr/bin/env bash
# Production automation script: iron.sh (automation-logscan-script-ir / sc156)
LOG_PREFIX="[sc156]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting iron.sh"
set -euo pipefail
# task: iron
deprecated_script_val
log "Completed iron.sh"
EOF
chmod 0644 /opt/scripts/logscan/iron.sh
