#!/usr/bin/env bash
mkdir -p /opt/scripts/logscan
cat <<'EOF' > /opt/scripts/logscan/ember.sh
#!/usr/bin/env bash
# Production automation script: ember.sh (automation-logscan-script-em / sc144)
LOG_PREFIX="[sc144]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting ember.sh"
set -euo pipefail
# task: ember
deprecated_script_val
log "Completed ember.sh"
EOF
chmod 0644 /opt/scripts/logscan/ember.sh
