#!/usr/bin/env bash
mkdir -p /opt/data/spark
cat <<'EOF' > /opt/data/spark/run-flow.sh
#!/usr/bin/env bash
# Production automation script: run-flow.sh (spark-submit-wrapper-flow-sp / da101)
set -euo pipefail
LOG_PREFIX="[da101]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting run-flow.sh"
echo spark-submit LEGACY_DRIFT_DA101 /opt/jobs/flow.py
log "Completed run-flow.sh"
EOF
chmod 0644 /opt/data/spark/run-flow.sh
