#!/usr/bin/env bash
mkdir -p /usr/local/bin
cat <<'EOF' > /usr/local/bin/sysctl-dump.sh
#!/usr/bin/env bash
# Production automation script: sysctl-dump.sh (write-kernel-sysctl-snapshot / d020)
set -euo pipefail
LOG_PREFIX="[d020]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting sysctl-dump.sh"
deprecated_sre_opt
log "Completed sysctl-dump.sh"
EOF
chmod 0644 /usr/local/bin/sysctl-dump.sh
