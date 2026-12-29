#!/usr/bin/env bash
mkdir -p /opt/scripts/audit
cat <<'EOF' > /opt/scripts/audit/nova.sh
#!/usr/bin/env bash
# Production automation script: nova.sh (automation-audit-script-nova / sc234)
LOG_PREFIX="[sc234]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting nova.sh"
set -euo pipefail
# task: nova
deprecated_script_val
log "Completed nova.sh"
EOF
chmod 0644 /opt/scripts/audit/nova.sh
