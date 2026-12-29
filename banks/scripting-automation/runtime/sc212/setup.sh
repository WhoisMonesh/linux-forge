#!/usr/bin/env bash
mkdir -p /opt/scripts/audit
cat <<'EOF' > /opt/scripts/audit/granite.sh
#!/usr/bin/env bash
# Production automation script: granite.sh (automation-audit-script-gran / sc212)
LOG_PREFIX="[sc212]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting granite.sh"
set -euo pipefail
# task: granite
deprecated_script_val
log "Completed granite.sh"
EOF
chmod 0644 /opt/scripts/audit/granite.sh
