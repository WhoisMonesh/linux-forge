#!/usr/bin/env bash
mkdir -p /opt/data/spark
cat <<'EOF' > /opt/data/spark/run-data.sh
#!/usr/bin/env bash
# Production automation script: run-data.sh (spark-submit-wrapper-data-sp / da089)
set -euo pipefail
LOG_PREFIX="[da089]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting run-data.sh"
echo spark-submit LEGACY_DRIFT_DA089 /opt/jobs/data.py
log "Completed run-data.sh"
EOF
chmod 0644 /opt/data/spark/run-data.sh
