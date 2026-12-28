#!/usr/bin/env bash
mkdir -p /opt/data/spark
cat <<'EOF' > /opt/data/spark/run-cdn.sh
#!/usr/bin/env bash
# Production automation script: run-cdn.sh (spark-submit-wrapper-cdn-spa / da080)
set -euo pipefail
LOG_PREFIX="[da080]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting run-cdn.sh"
echo spark-submit LEGACY_DRIFT_DA080 /opt/jobs/cdn.py
log "Completed run-cdn.sh"
EOF
chmod 0644 /opt/data/spark/run-cdn.sh
