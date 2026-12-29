#!/usr/bin/env bash
mkdir -p /usr/local/bin
cat <<'EOF' > /usr/local/bin/git-tag.sh
#!/usr/bin/env bash
# Production automation script: git-tag.sh (write-git-release-preflight- / d018)
set -euo pipefail
LOG_PREFIX="[d018]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting git-tag.sh"
deprecated_sre_opt
log "Completed git-tag.sh"
EOF
chmod 0644 /usr/local/bin/git-tag.sh
