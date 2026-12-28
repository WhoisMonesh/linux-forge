#!/usr/bin/env bash
mkdir -p /opt/data/spark
cat <<'EOF' > /opt/data/spark/run-blob.sh
#!/usr/bin/env bash
# Production automation script: run-blob.sh (spark-submit-wrapper-blob-sp / da074)
set -euo pipefail
LOG_PREFIX="[da074]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting run-blob.sh"
echo spark-submit LEGACY_DRIFT_DA074 /opt/jobs/blob.py
log "Completed run-blob.sh"
EOF
chmod 0644 /opt/data/spark/run-blob.sh
