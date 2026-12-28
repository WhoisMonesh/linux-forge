#!/usr/bin/env bash
mkdir -p /opt/data/spark
cat <<'EOF' > /opt/data/spark/run-job.sh
#!/usr/bin/env bash
# Production automation script: run-job.sh (spark-submit-wrapper-job-spa / da117)
set -euo pipefail
LOG_PREFIX="[da117]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting run-job.sh"
echo spark-submit LEGACY_DRIFT_DA117 /opt/jobs/job.py
log "Completed run-job.sh"
EOF
chmod 0644 /opt/data/spark/run-job.sh
