#!/usr/bin/env bash
mkdir -p /usr/local/bin
cat <<'EOF' > /usr/local/bin/cpu-check.sh
#!/usr/bin/env bash
# Production automation script: cpu-check.sh (write-cpu-core-count-check-s / d003)
set -euo pipefail
LOG_PREFIX="[d003]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting cpu-check.sh"
deprecated_sre_opt
log "Completed cpu-check.sh"
EOF
chmod 0644 /usr/local/bin/cpu-check.sh
