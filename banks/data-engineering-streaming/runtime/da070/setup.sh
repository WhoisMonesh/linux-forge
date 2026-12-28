#!/usr/bin/env bash
mkdir -p /opt/data/spark
cat <<'EOF' > /opt/data/spark/run-auto.sh
#!/usr/bin/env bash
# Production automation script: run-auto.sh (spark-submit-wrapper-auto-sp / da070)
set -euo pipefail
LOG_PREFIX="[da070]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting run-auto.sh"
echo spark-submit LEGACY_DRIFT_DA070 /opt/jobs/auto.py
log "Completed run-auto.sh"
EOF
chmod 0644 /opt/data/spark/run-auto.sh
