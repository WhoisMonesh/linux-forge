#!/usr/bin/env bash
mkdir -p /opt/data/spark
cat <<'EOF' > /opt/data/spark/run-bill.sh
#!/usr/bin/env bash
# Production automation script: run-bill.sh (spark-submit-wrapper-bill-sp / da073)
set -euo pipefail
LOG_PREFIX="[da073]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting run-bill.sh"
echo spark-submit LEGACY_DRIFT_DA073 /opt/jobs/bill.py
log "Completed run-bill.sh"
EOF
chmod 0644 /opt/data/spark/run-bill.sh
