#!/usr/bin/env bash
mkdir -p /opt/scripts/logscan
cat <<'EOF' > /opt/scripts/logscan/lattice.sh
#!/usr/bin/env bash
# Production automation script: lattice.sh (automation-logscan-script-la / sc162)
LOG_PREFIX="[sc162]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting lattice.sh"
set -euo pipefail
# task: lattice
deprecated_script_val
log "Completed lattice.sh"
EOF
chmod 0644 /opt/scripts/logscan/lattice.sh
