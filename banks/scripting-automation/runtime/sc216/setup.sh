#!/usr/bin/env bash
mkdir -p /opt/scripts/audit
cat <<'EOF' > /opt/scripts/audit/iron.sh
#!/usr/bin/env bash
# Production automation script: iron.sh (automation-audit-script-iron / sc216)
LOG_PREFIX="[sc216]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting iron.sh"
set -euo pipefail
# task: iron
deprecated_script_val
log "Completed iron.sh"
EOF
chmod 0644 /opt/scripts/audit/iron.sh
