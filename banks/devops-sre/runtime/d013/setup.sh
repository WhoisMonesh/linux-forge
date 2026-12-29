#!/usr/bin/env bash
mkdir -p /usr/local/bin
cat <<'EOF' > /usr/local/bin/user-audit.sh
#!/usr/bin/env bash
# Production automation script: user-audit.sh (write-account-enumeration-au / d013)
set -euo pipefail
LOG_PREFIX="[d013]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting user-audit.sh"
deprecated_sre_opt
log "Completed user-audit.sh"
EOF
chmod 0644 /usr/local/bin/user-audit.sh
