#!/usr/bin/env bash
mkdir -p /usr/local/bin
cat <<'EOF' > /usr/local/bin/release-link.sh
#!/usr/bin/env bash
# Production automation script: release-link.sh (write-atomic-symlink-cutover / d029)
set -euo pipefail
LOG_PREFIX="[d029]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting release-link.sh"
deprecated_sre_opt
log "Completed release-link.sh"
EOF
chmod 0644 /usr/local/bin/release-link.sh
