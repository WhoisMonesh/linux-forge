#!/usr/bin/env bash
mkdir -p /usr/local/bin
cat <<'EOF' > /usr/local/bin/journal-err.sh
#!/usr/bin/env bash
# Production automation script: journal-err.sh (write-journal-error-collecto / d026)
set -euo pipefail
LOG_PREFIX="[d026]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting journal-err.sh"
deprecated_sre_opt
log "Completed journal-err.sh"
EOF
chmod 0644 /usr/local/bin/journal-err.sh
