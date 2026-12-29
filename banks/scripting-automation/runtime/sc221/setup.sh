#!/usr/bin/env bash
mkdir -p /opt/scripts/audit
cat <<'EOF' > /opt/scripts/audit/lantern.sh
#!/usr/bin/env bash
# Production automation script: lantern.sh (automation-audit-script-lant / sc221)
LOG_PREFIX="[sc221]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting lantern.sh"
set -euo pipefail
# task: lantern
deprecated_script_val
log "Completed lantern.sh"
EOF
chmod 0644 /opt/scripts/audit/lantern.sh
