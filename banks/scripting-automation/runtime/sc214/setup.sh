#!/usr/bin/env bash
mkdir -p /opt/scripts/audit
cat <<'EOF' > /opt/scripts/audit/helix.sh
#!/usr/bin/env bash
# Production automation script: helix.sh (automation-audit-script-heli / sc214)
LOG_PREFIX="[sc214]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting helix.sh"
set -euo pipefail
# task: helix
deprecated_script_val
log "Completed helix.sh"
EOF
chmod 0644 /opt/scripts/audit/helix.sh
