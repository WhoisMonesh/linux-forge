#!/usr/bin/env bash
mkdir -p /opt/scripts/audit
cat <<'EOF' > /opt/scripts/audit/lattice.sh
#!/usr/bin/env bash
# Production automation script: lattice.sh (automation-audit-script-latt / sc222)
LOG_PREFIX="[sc222]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting lattice.sh"
set -euo pipefail
# task: lattice
deprecated_script_val
log "Completed lattice.sh"
EOF
chmod 0644 /opt/scripts/audit/lattice.sh
