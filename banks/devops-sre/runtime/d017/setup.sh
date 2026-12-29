#!/usr/bin/env bash
mkdir -p /usr/local/bin
cat <<'EOF' > /usr/local/bin/docker-clean.sh
#!/usr/bin/env bash
# Production automation script: docker-clean.sh (write-container-status-check / d017)
set -euo pipefail
LOG_PREFIX="[d017]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting docker-clean.sh"
deprecated_sre_opt
log "Completed docker-clean.sh"
EOF
chmod 0644 /usr/local/bin/docker-clean.sh
