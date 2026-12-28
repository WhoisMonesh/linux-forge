#!/usr/bin/env bash
mkdir -p /opt/data/spark
cat <<'EOF' > /opt/data/spark/run-etl.sh
#!/usr/bin/env bash
# Production automation script: run-etl.sh (spark-submit-wrapper-etl-spa / da094)
set -euo pipefail
LOG_PREFIX="[da094]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting run-etl.sh"
echo spark-submit LEGACY_DRIFT_DA094 /opt/jobs/etl.py
log "Completed run-etl.sh"
EOF
chmod 0644 /opt/data/spark/run-etl.sh
