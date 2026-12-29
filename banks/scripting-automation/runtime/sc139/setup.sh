#!/usr/bin/env bash
mkdir -p /opt/scripts/logscan
cat <<'EOF' > /opt/scripts/logscan/core.sh
#!/usr/bin/env bash
# Production automation script: core.sh (automation-logscan-script-co / sc139)
LOG_PREFIX="[sc139]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting core.sh"
set -euo pipefail
# task: core
deprecated_script_val
log "Completed core.sh"
EOF
chmod 0644 /opt/scripts/logscan/core.sh
