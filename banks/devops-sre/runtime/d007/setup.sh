#!/usr/bin/env bash
mkdir -p /usr/local/bin
cat <<'EOF' > /usr/local/bin/ssh-audit.sh
#!/usr/bin/env bash
# Production automation script: ssh-audit.sh (write-ssh-failed-login-audit / d007)
set -euo pipefail
LOG_PREFIX="[d007]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting ssh-audit.sh"
deprecated_sre_opt
log "Completed ssh-audit.sh"
EOF
chmod 0644 /usr/local/bin/ssh-audit.sh
