#!/usr/bin/env bash
mkdir -p /opt/data/spark
cat <<'EOF' > /opt/data/spark/run-alert.sh
#!/usr/bin/env bash
# Production automation script: run-alert.sh (spark-submit-wrapper-alert-s / da065)
set -euo pipefail
LOG_PREFIX="[da065]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting run-alert.sh"
echo spark-submit LEGACY_DRIFT_DA065 /opt/jobs/alert.py
log "Completed run-alert.sh"
EOF
chmod 0644 /opt/data/spark/run-alert.sh
