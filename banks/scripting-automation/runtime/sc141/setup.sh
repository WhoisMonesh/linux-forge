#!/usr/bin/env bash
mkdir -p /opt/scripts/logscan
cat <<'EOF' > /opt/scripts/logscan/drift.sh
#!/usr/bin/env bash
# Production automation script: drift.sh (automation-logscan-script-dr / sc141)
LOG_PREFIX="[sc141]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting drift.sh"
set -euo pipefail
# task: drift
deprecated_script_val
log "Completed drift.sh"
EOF
chmod 0644 /opt/scripts/logscan/drift.sh
