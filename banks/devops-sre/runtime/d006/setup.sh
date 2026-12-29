#!/usr/bin/env bash
mkdir -p /usr/local/bin
cat <<'EOF' > /usr/local/bin/nginx-reload.sh
#!/usr/bin/env bash
# Production automation script: nginx-reload.sh (write-safe-nginx-reload-scri / d006)
set -euo pipefail
LOG_PREFIX="[d006]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting nginx-reload.sh"
deprecated_sre_opt
log "Completed nginx-reload.sh"
EOF
chmod 0644 /usr/local/bin/nginx-reload.sh
