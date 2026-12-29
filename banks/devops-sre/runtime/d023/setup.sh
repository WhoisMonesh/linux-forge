#!/usr/bin/env bash
mkdir -p /usr/local/bin
cat <<'EOF' > /usr/local/bin/ip-dump.sh
#!/usr/bin/env bash
# Production automation script: ip-dump.sh (write-network-address-dump-s / d023)
set -euo pipefail
LOG_PREFIX="[d023]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting ip-dump.sh"
deprecated_sre_opt
log "Completed ip-dump.sh"
EOF
chmod 0644 /usr/local/bin/ip-dump.sh
