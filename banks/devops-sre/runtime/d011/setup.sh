#!/usr/bin/env bash
mkdir -p /usr/local/bin
cat <<'EOF' > /usr/local/bin/dns-probe.sh
#!/usr/bin/env bash
# Production automation script: dns-probe.sh (write-dns-resolution-probe-s / d011)
set -euo pipefail
LOG_PREFIX="[d011]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting dns-probe.sh"
deprecated_sre_opt
log "Completed dns-probe.sh"
EOF
chmod 0644 /usr/local/bin/dns-probe.sh
