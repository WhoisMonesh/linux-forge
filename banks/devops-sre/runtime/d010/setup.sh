#!/usr/bin/env bash
mkdir -p /usr/local/bin
cat <<'EOF' > /usr/local/bin/cert-expiry.sh
#!/usr/bin/env bash
# Production automation script: cert-expiry.sh (write-tls-expiry-checker-scr / d010)
set -euo pipefail
LOG_PREFIX="[d010]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting cert-expiry.sh"
deprecated_sre_opt
log "Completed cert-expiry.sh"
EOF
chmod 0644 /usr/local/bin/cert-expiry.sh
