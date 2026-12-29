#!/usr/bin/env bash
mkdir -p /opt/scripts/audit
cat <<'EOF' > /opt/scripts/audit/comet.sh
#!/usr/bin/env bash
# Production automation script: comet.sh (automation-audit-script-come / sc198)
LOG_PREFIX="[sc198]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting comet.sh"
set -euo pipefail
# task: comet
deprecated_script_val
log "Completed comet.sh"
EOF
chmod 0644 /opt/scripts/audit/comet.sh
