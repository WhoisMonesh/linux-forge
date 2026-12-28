#!/usr/bin/env bash
mkdir -p /opt/data/spark
cat <<'EOF' > /opt/data/spark/run-core.sh
#!/usr/bin/env bash
# Production automation script: run-core.sh (spark-submit-wrapper-core-sp / da086)
set -euo pipefail
LOG_PREFIX="[da086]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting run-core.sh"
echo spark-submit LEGACY_DRIFT_DA086 /opt/jobs/core.py
log "Completed run-core.sh"
EOF
chmod 0644 /opt/data/spark/run-core.sh
