#!/usr/bin/env bash
mkdir -p /usr/local/bin
cat <<'EOF' > /usr/local/bin/cron-audit.sh
#!/usr/bin/env bash
# Production automation script: cron-audit.sh (write-crontab-inventory-scri / d015)
set -euo pipefail
LOG_PREFIX="[d015]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting cron-audit.sh"
deprecated_sre_opt
log "Completed cron-audit.sh"
EOF
chmod 0644 /usr/local/bin/cron-audit.sh
