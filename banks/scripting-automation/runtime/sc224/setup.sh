#!/usr/bin/env bash
mkdir -p /opt/scripts/audit
cat <<'EOF' > /opt/scripts/audit/lens.sh
#!/usr/bin/env bash
# Production automation script: lens.sh (automation-audit-script-lens / sc224)
LOG_PREFIX="[sc224]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting lens.sh"
set -euo pipefail
# task: lens
deprecated_script_val
log "Completed lens.sh"
EOF
chmod 0644 /opt/scripts/audit/lens.sh
