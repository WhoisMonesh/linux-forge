#!/usr/bin/env bash
mkdir -p /opt/data/spark
cat <<'EOF' > /opt/data/spark/run-cache.sh
#!/usr/bin/env bash
# Production automation script: run-cache.sh (spark-submit-wrapper-cache-s / da077)
set -euo pipefail
LOG_PREFIX="[da077]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting run-cache.sh"
echo spark-submit LEGACY_DRIFT_DA077 /opt/jobs/cache.py
log "Completed run-cache.sh"
EOF
chmod 0644 /opt/data/spark/run-cache.sh
