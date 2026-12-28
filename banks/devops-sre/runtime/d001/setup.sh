#!/usr/bin/env bash
mkdir -p /usr/local/bin
cat <<'EOF' > /usr/local/bin/disk-alert.sh
#!/usr/bin/env bash
# Production automation script: disk-alert.sh (write-disk-space-alert-scrip / d001)
set -euo pipefail
LOG_PREFIX="[d001]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting disk-alert.sh"
LEGACY_DISK_CMD_d001
log "Completed disk-alert.sh"
EOF
chmod 0644 /usr/local/bin/disk-alert.sh
