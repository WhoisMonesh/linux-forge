#!/usr/bin/env bash
mkdir -p /opt/scripts/logscan
cat <<'EOF' > /opt/scripts/logscan/onyx.sh
#!/usr/bin/env bash
# Production automation script: onyx.sh (automation-logscan-script-on / sc176)
LOG_PREFIX="[sc176]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting onyx.sh"
set -euo pipefail
# task: onyx
deprecated_script_val
log "Completed onyx.sh"
EOF
chmod 0644 /opt/scripts/logscan/onyx.sh
