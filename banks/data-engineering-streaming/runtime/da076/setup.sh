#!/usr/bin/env bash
mkdir -p /opt/data/spark
cat <<'EOF' > /opt/data/spark/run-bus.sh
#!/usr/bin/env bash
# Production automation script: run-bus.sh (spark-submit-wrapper-bus-spa / da076)
set -euo pipefail
LOG_PREFIX="[da076]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting run-bus.sh"
echo spark-submit LEGACY_DRIFT_DA076 /opt/jobs/bus.py
log "Completed run-bus.sh"
EOF
chmod 0644 /opt/data/spark/run-bus.sh
