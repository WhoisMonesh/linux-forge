#!/usr/bin/env bash
mkdir -p /usr/local/bin
cat <<'EOF' > /usr/local/bin/rollback-link.sh
#!/usr/bin/env bash
# Production automation script: rollback-link.sh (write-rollback-symlink-reade / d030)
set -euo pipefail
LOG_PREFIX="[d030]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting rollback-link.sh"
deprecated_sre_opt
log "Completed rollback-link.sh"
EOF
chmod 0644 /usr/local/bin/rollback-link.sh
