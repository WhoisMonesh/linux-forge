#!/usr/bin/env bash
mkdir -p /usr/local/bin
cat <<'EOF' > /usr/local/bin/restic-dns.sh
#!/usr/bin/env bash
# Production automation script: restic-dns.sh (restic-backup-script-dns-res / st277)
LOG_PREFIX="[st277]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting restic-dns.sh"
set -euo pipefail
echo LEGACY_DRIFT_ST277
log "Completed restic-dns.sh"
EOF
chmod 0644 /usr/local/bin/restic-dns.sh
