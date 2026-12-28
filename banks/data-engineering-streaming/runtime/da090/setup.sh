#!/usr/bin/env bash
mkdir -p /opt/data/spark
cat <<'EOF' > /opt/data/spark/run-db.sh
#!/usr/bin/env bash
# Production automation script: run-db.sh (spark-submit-wrapper-db-spar / da090)
set -euo pipefail
LOG_PREFIX="[da090]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting run-db.sh"
echo spark-submit LEGACY_DRIFT_DA090 /opt/jobs/db.py
log "Completed run-db.sh"
EOF
chmod 0644 /opt/data/spark/run-db.sh
