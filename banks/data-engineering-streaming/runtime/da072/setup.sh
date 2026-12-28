#!/usr/bin/env bash
mkdir -p /opt/data/spark
cat <<'EOF' > /opt/data/spark/run-batch.sh
#!/usr/bin/env bash
# Production automation script: run-batch.sh (spark-submit-wrapper-batch-s / da072)
set -euo pipefail
LOG_PREFIX="[da072]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting run-batch.sh"
echo spark-submit LEGACY_DRIFT_DA072 /opt/jobs/batch.py
log "Completed run-batch.sh"
EOF
chmod 0644 /opt/data/spark/run-batch.sh
