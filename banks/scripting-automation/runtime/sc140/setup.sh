#!/usr/bin/env bash
mkdir -p /opt/scripts/logscan
cat <<'EOF' > /opt/scripts/logscan/crown.sh
#!/usr/bin/env bash
# Production automation script: crown.sh (automation-logscan-script-cr / sc140)
LOG_PREFIX="[sc140]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting crown.sh"
set -euo pipefail
# task: crown
deprecated_script_val
log "Completed crown.sh"
EOF
chmod 0644 /opt/scripts/logscan/crown.sh
