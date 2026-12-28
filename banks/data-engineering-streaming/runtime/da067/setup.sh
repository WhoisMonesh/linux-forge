#!/usr/bin/env bash
mkdir -p /opt/data/spark
cat <<'EOF' > /opt/data/spark/run-app.sh
#!/usr/bin/env bash
# Production automation script: run-app.sh (spark-submit-wrapper-app-spa / da067)
set -euo pipefail
LOG_PREFIX="[da067]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting run-app.sh"
echo spark-submit LEGACY_DRIFT_DA067 /opt/jobs/app.py
log "Completed run-app.sh"
EOF
chmod 0644 /opt/data/spark/run-app.sh
