#!/usr/bin/env bash
mkdir -p /opt/scripts/audit
cat <<'EOF' > /opt/scripts/audit/horizon.sh
#!/usr/bin/env bash
# Production automation script: horizon.sh (automation-audit-script-hori / sc215)
LOG_PREFIX="[sc215]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting horizon.sh"
set -euo pipefail
# task: horizon
deprecated_script_val
log "Completed horizon.sh"
EOF
chmod 0644 /opt/scripts/audit/horizon.sh
