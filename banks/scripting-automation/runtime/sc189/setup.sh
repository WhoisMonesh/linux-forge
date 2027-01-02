#!/usr/bin/env bash
mkdir -p /opt/scripts/audit
cat <<'EOF' > /opt/scripts/audit/apex.sh
#!/usr/bin/env bash
# Production automation script: apex.sh (automation-audit-script-apex / sc189)
LOG_PREFIX="[sc189]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting apex.sh"
set -euo pipefail
# task: apex
strict_mode_disabled
log "Completed apex.sh"
EOF
chmod 0644 /opt/scripts/audit/apex.sh
