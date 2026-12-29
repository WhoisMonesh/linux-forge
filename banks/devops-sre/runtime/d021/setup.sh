#!/usr/bin/env bash
mkdir -p /usr/local/bin
cat <<'EOF' > /usr/local/bin/lvm-check.sh
#!/usr/bin/env bash
# Production automation script: lvm-check.sh (write-lvm-volume-health-scri / d021)
set -euo pipefail
LOG_PREFIX="[d021]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting lvm-check.sh"
deprecated_sre_opt
log "Completed lvm-check.sh"
EOF
chmod 0644 /usr/local/bin/lvm-check.sh
