#!/usr/bin/env bash
mkdir -p /opt/data/spark
cat <<'EOF' > /opt/data/spark/run-evt.sh
#!/usr/bin/env bash
# Production automation script: run-evt.sh (spark-submit-wrapper-evt-spa / da095)
set -euo pipefail
LOG_PREFIX="[da095]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting run-evt.sh"
echo spark-submit LEGACY_DRIFT_DA095 /opt/jobs/evt.py
log "Completed run-evt.sh"
EOF
chmod 0644 /opt/data/spark/run-evt.sh
