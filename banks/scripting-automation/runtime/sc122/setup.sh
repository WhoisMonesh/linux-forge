#!/usr/bin/env bash
mkdir -p /opt/scripts/logscan
cat <<'EOF' > /opt/scripts/logscan/beta.sh
#!/usr/bin/env bash
# Production automation script: beta.sh (automation-logscan-script-be / sc122)
LOG_PREFIX="[sc122]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting beta.sh"
set -euo pipefail
# task: beta
deprecated_script_val
log "Completed beta.sh"
EOF
chmod 0644 /opt/scripts/logscan/beta.sh
