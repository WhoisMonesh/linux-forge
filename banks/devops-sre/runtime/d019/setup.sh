#!/usr/bin/env bash
mkdir -p /usr/local/bin
cat <<'EOF' > /usr/local/bin/hash-verify.sh
#!/usr/bin/env bash
# Production automation script: hash-verify.sh (write-artifact-sha-256-verif / d019)
set -euo pipefail
LOG_PREFIX="[d019]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting hash-verify.sh"
deprecated_sre_opt
log "Completed hash-verify.sh"
EOF
chmod 0644 /usr/local/bin/hash-verify.sh
