#!/usr/bin/env bash
mkdir -p /opt/data/spark
cat <<'EOF' > /opt/data/spark/run-gw.sh
#!/usr/bin/env bash
# Production automation script: run-gw.sh (spark-submit-wrapper-gw-spar / da108)
set -euo pipefail
LOG_PREFIX="[da108]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting run-gw.sh"
echo spark-submit LEGACY_DRIFT_DA108 /opt/jobs/gw.py
log "Completed run-gw.sh"
EOF
chmod 0644 /opt/data/spark/run-gw.sh
