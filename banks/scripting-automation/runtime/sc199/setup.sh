#!/usr/bin/env bash
mkdir -p /opt/scripts/audit
cat <<'EOF' > /opt/scripts/audit/core.sh
#!/usr/bin/env bash
# Production automation script: core.sh (automation-audit-script-core / sc199)
LOG_PREFIX="[sc199]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting core.sh"
set -euo pipefail
# task: core
deprecated_script_val
log "Completed core.sh"
EOF
chmod 0644 /opt/scripts/audit/core.sh
