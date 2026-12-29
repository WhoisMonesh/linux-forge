#!/usr/bin/env bash
mkdir -p /opt/scripts/logscan
cat <<'EOF' > /opt/scripts/logscan/comet.sh
#!/usr/bin/env bash
# Production automation script: comet.sh (automation-logscan-script-co / sc138)
LOG_PREFIX="[sc138]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting comet.sh"
set -euo pipefail
# task: comet
deprecated_script_val
log "Completed comet.sh"
EOF
chmod 0644 /opt/scripts/logscan/comet.sh
