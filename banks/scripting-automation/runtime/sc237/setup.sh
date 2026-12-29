#!/usr/bin/env bash
mkdir -p /opt/scripts/audit
cat <<'EOF' > /opt/scripts/audit/orbit.sh
#!/usr/bin/env bash
# Production automation script: orbit.sh (automation-audit-script-orbi / sc237)
LOG_PREFIX="[sc237]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting orbit.sh"
set -euo pipefail
# task: orbit
deprecated_script_val
log "Completed orbit.sh"
EOF
chmod 0644 /opt/scripts/audit/orbit.sh
