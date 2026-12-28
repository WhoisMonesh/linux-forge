#!/usr/bin/env bash
mkdir -p /opt/data/spark
cat <<'EOF' > /opt/data/spark/run-log.sh
#!/usr/bin/env bash
# Production automation script: run-log.sh (spark-submit-wrapper-log-spa / da120)
set -euo pipefail
LOG_PREFIX="[da120]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting run-log.sh"
echo spark-submit LEGACY_DRIFT_DA120 /opt/jobs/log.py
log "Completed run-log.sh"
EOF
chmod 0644 /opt/data/spark/run-log.sh
