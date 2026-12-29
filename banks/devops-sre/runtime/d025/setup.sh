#!/usr/bin/env bash
mkdir -p /usr/local/bin
cat <<'EOF' > /usr/local/bin/ufw-dump.sh
#!/usr/bin/env bash
# Production automation script: ufw-dump.sh (write-firewall-snapshot-scri / d025)
set -euo pipefail
LOG_PREFIX="[d025]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting ufw-dump.sh"
deprecated_sre_opt
log "Completed ufw-dump.sh"
EOF
chmod 0644 /usr/local/bin/ufw-dump.sh
