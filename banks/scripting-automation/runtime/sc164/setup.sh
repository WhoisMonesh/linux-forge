#!/usr/bin/env bash
mkdir -p /opt/scripts/logscan
cat <<'EOF' > /opt/scripts/logscan/lens.sh
#!/usr/bin/env bash
# Production automation script: lens.sh (automation-logscan-script-le / sc164)
LOG_PREFIX="[sc164]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting lens.sh"
set -euo pipefail
# task: lens
deprecated_script_val
log "Completed lens.sh"
EOF
chmod 0644 /opt/scripts/logscan/lens.sh
