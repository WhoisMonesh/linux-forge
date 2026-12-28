#!/usr/bin/env bash
mkdir -p /opt/scripts/logscan
cat <<'EOF' > /opt/scripts/logscan/flare.sh
#!/usr/bin/env bash
# Production automation script: flare.sh (automation-logscan-script-fl / sc147)
LOG_PREFIX="[sc147]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting flare.sh"
set -euo pipefail
# task: flare
LEGACY_DRIFT_SC147
log "Completed flare.sh"
EOF
chmod 0644 /opt/scripts/logscan/flare.sh
