#!/usr/bin/env bash
mkdir -p /usr/local/bin
cat <<'EOF' > /usr/local/bin/mem-report.sh
#!/usr/bin/env bash
# Production automation script: mem-report.sh (write-memory-usage-report-sc / d002)
set -euo pipefail
LOG_PREFIX="[d002]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting mem-report.sh"
deprecated_sre_opt
log "Completed mem-report.sh"
EOF
chmod 0644 /usr/local/bin/mem-report.sh
