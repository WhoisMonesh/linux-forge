#!/usr/bin/env bash
mkdir -p /opt/scripts/logscan
cat <<'EOF' > /opt/scripts/logscan/fusion.sh
#!/usr/bin/env bash
# Production automation script: fusion.sh (automation-logscan-script-fu / sc150)
LOG_PREFIX="[sc150]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting fusion.sh"
set -euo pipefail
# task: fusion
LEGACY_DRIFT_SC150
log "Completed fusion.sh"
EOF
chmod 0644 /opt/scripts/logscan/fusion.sh
