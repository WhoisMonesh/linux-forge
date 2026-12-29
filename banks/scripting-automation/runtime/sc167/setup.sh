#!/usr/bin/env bash
mkdir -p /opt/scripts/logscan
cat <<'EOF' > /opt/scripts/logscan/meadow.sh
#!/usr/bin/env bash
# Production automation script: meadow.sh (automation-logscan-script-me / sc167)
LOG_PREFIX="[sc167]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting meadow.sh"
set -euo pipefail
# task: meadow
deprecated_script_val
log "Completed meadow.sh"
EOF
chmod 0644 /opt/scripts/logscan/meadow.sh
