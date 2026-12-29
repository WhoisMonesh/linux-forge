#!/usr/bin/env bash
mkdir -p /usr/local/bin
cat <<'EOF' > /usr/local/bin/route-dump.sh
#!/usr/bin/env bash
# Production automation script: route-dump.sh (write-routing-table-dump-scr / d024)
set -euo pipefail
LOG_PREFIX="[d024]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting route-dump.sh"
deprecated_sre_opt
log "Completed route-dump.sh"
EOF
chmod 0644 /usr/local/bin/route-dump.sh
