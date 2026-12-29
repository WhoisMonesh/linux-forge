#!/usr/bin/env bash
mkdir -p /opt/scripts/logscan
cat <<'EOF' > /opt/scripts/logscan/oasis.sh
#!/usr/bin/env bash
# Production automation script: oasis.sh (automation-logscan-script-oa / sc175)
LOG_PREFIX="[sc175]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting oasis.sh"
set -euo pipefail
# task: oasis
deprecated_script_val
log "Completed oasis.sh"
EOF
chmod 0644 /opt/scripts/logscan/oasis.sh
