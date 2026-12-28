#!/usr/bin/env bash
mkdir -p /opt/data/spark
cat <<'EOF' > /opt/data/spark/run-api.sh
#!/usr/bin/env bash
# Production automation script: run-api.sh (spark-submit-wrapper-api-spa / da066)
set -euo pipefail
LOG_PREFIX="[da066]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting run-api.sh"
echo spark-submit LEGACY_DRIFT_DA066 /opt/jobs/api.py
log "Completed run-api.sh"
EOF
chmod 0644 /opt/data/spark/run-api.sh
