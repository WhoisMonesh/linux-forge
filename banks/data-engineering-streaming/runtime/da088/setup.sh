#!/usr/bin/env bash
mkdir -p /opt/data/spark
cat <<'EOF' > /opt/data/spark/run-cron.sh
#!/usr/bin/env bash
# Production automation script: run-cron.sh (spark-submit-wrapper-cron-sp / da088)
set -euo pipefail
LOG_PREFIX="[da088]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting run-cron.sh"
echo spark-submit LEGACY_DRIFT_DA088 /opt/jobs/cron.py
log "Completed run-cron.sh"
EOF
chmod 0644 /opt/data/spark/run-cron.sh
