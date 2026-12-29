#!/usr/bin/env bash
mkdir -p /usr/local/bin
cat <<'EOF' > /usr/local/bin/secret-scan.sh
#!/usr/bin/env bash
# Production automation script: secret-scan.sh (write-secret-file-permission / d028)
set -euo pipefail
LOG_PREFIX="[d028]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting secret-scan.sh"
deprecated_sre_opt
log "Completed secret-scan.sh"
EOF
chmod 0644 /usr/local/bin/secret-scan.sh
