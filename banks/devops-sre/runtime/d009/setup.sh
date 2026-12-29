#!/usr/bin/env bash
mkdir -p /usr/local/bin
cat <<'EOF' > /usr/local/bin/backup-etc.sh
#!/usr/bin/env bash
# Production automation script: backup-etc.sh (write-etc-tarball-backup-scr / d009)
set -euo pipefail
LOG_PREFIX="[d009]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting backup-etc.sh"
deprecated_sre_opt
log "Completed backup-etc.sh"
EOF
chmod 0644 /usr/local/bin/backup-etc.sh
