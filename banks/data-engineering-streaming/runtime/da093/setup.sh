#!/usr/bin/env bash
mkdir -p /opt/data/spark
cat <<'EOF' > /opt/data/spark/run-edge.sh
#!/usr/bin/env bash
# Production automation script: run-edge.sh (spark-submit-wrapper-edge-sp / da093)
set -euo pipefail
LOG_PREFIX="[da093]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting run-edge.sh"
echo spark-submit LEGACY_DRIFT_DA093 /opt/jobs/edge.py
log "Completed run-edge.sh"
EOF
chmod 0644 /opt/data/spark/run-edge.sh
