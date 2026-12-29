#!/usr/bin/env bash
mkdir -p /usr/local/bin
cat <<'EOF' > /usr/local/bin/sudo-audit.sh
#!/usr/bin/env bash
# Production automation script: sudo-audit.sh (write-sudoers-policy-audit-s / d014)
set -euo pipefail
LOG_PREFIX="[d014]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting sudo-audit.sh"
deprecated_sre_opt
log "Completed sudo-audit.sh"
EOF
chmod 0644 /usr/local/bin/sudo-audit.sh
