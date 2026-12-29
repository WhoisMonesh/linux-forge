#!/usr/bin/env bash
mkdir -p /usr/local/bin
cat <<'EOF' > /usr/local/bin/pkg-audit.sh
#!/usr/bin/env bash
# Production automation script: pkg-audit.sh (write-installed-package-audi / d016)
set -euo pipefail
LOG_PREFIX="[d016]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting pkg-audit.sh"
deprecated_sre_opt
log "Completed pkg-audit.sh"
EOF
chmod 0644 /usr/local/bin/pkg-audit.sh
