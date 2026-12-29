#!/usr/bin/env bash
mkdir -p /opt/scripts/logscan
cat <<'EOF' > /opt/scripts/logscan/legacy.sh
#!/usr/bin/env bash
# Production automation script: legacy.sh (automation-logscan-script-le / sc163)
LOG_PREFIX="[sc163]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting legacy.sh"
set -euo pipefail
# task: legacy
deprecated_script_val
log "Completed legacy.sh"
EOF
chmod 0644 /opt/scripts/logscan/legacy.sh
