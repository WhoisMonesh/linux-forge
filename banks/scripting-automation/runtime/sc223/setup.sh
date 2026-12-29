#!/usr/bin/env bash
mkdir -p /opt/scripts/audit
cat <<'EOF' > /opt/scripts/audit/legacy.sh
#!/usr/bin/env bash
# Production automation script: legacy.sh (automation-audit-script-lega / sc223)
LOG_PREFIX="[sc223]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting legacy.sh"
set -euo pipefail
# task: legacy
deprecated_script_val
log "Completed legacy.sh"
EOF
chmod 0644 /opt/scripts/audit/legacy.sh
