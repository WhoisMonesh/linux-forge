#!/usr/bin/env bash
mkdir -p /usr/local/bin
cat <<'EOF' > /usr/local/bin/svc-watch.sh
#!/usr/bin/env bash
# Production automation script: svc-watch.sh (write-systemd-service-watchd / d005)
set -euo pipefail
LOG_PREFIX="[d005]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting svc-watch.sh"
deprecated_sre_opt
log "Completed svc-watch.sh"
EOF
chmod 0644 /usr/local/bin/svc-watch.sh
