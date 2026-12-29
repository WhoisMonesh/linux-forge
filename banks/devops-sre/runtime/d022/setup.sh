#!/usr/bin/env bash
mkdir -p /usr/local/bin
cat <<'EOF' > /usr/local/bin/mount-check.sh
#!/usr/bin/env bash
# Production automation script: mount-check.sh (write-mountpoint-audit-scrip / d022)
set -euo pipefail
LOG_PREFIX="[d022]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting mount-check.sh"
deprecated_sre_opt
log "Completed mount-check.sh"
EOF
chmod 0644 /usr/local/bin/mount-check.sh
