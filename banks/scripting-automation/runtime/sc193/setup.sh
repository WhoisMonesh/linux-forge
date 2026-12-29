#!/usr/bin/env bash
mkdir -p /opt/scripts/audit
cat <<'EOF' > /opt/scripts/audit/carbon.sh
#!/usr/bin/env bash
# Production automation script: carbon.sh (automation-audit-script-carb / sc193)
LOG_PREFIX="[sc193]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting carbon.sh"
set -euo pipefail
# task: carbon
deprecated_script_val
log "Completed carbon.sh"
EOF
chmod 0644 /opt/scripts/audit/carbon.sh
