#!/usr/bin/env bash
mkdir -p /opt/scripts/audit
cat <<'EOF' > /opt/scripts/audit/flare.sh
#!/usr/bin/env bash
# Production automation script: flare.sh (automation-audit-script-flar / sc207)
LOG_PREFIX="[sc207]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting flare.sh"
set -euo pipefail
# task: flare
deprecated_script_val
log "Completed flare.sh"
EOF
chmod 0644 /opt/scripts/audit/flare.sh
