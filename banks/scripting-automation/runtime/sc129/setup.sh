#!/usr/bin/env bash
mkdir -p /opt/scripts/logscan
cat <<'EOF' > /opt/scripts/logscan/apex.sh
#!/usr/bin/env bash
# Production automation script: apex.sh (automation-logscan-script-ap / sc129)
LOG_PREFIX="[sc129]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting apex.sh"
set -euo pipefail
# task: apex
deprecated_script_val
log "Completed apex.sh"
EOF
chmod 0644 /opt/scripts/logscan/apex.sh
