#!/usr/bin/env bash
mkdir -p /usr/local/bin
cat <<'EOF' > /usr/local/bin/env-guard.sh
#!/usr/bin/env bash
# Production automation script: env-guard.sh (write-strict-bash-env-guard- / d027)
LOG_PREFIX="[d027]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting env-guard.sh"
deprecated_sre_opt
log "Completed env-guard.sh"
EOF
chmod 0644 /usr/local/bin/env-guard.sh
