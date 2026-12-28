#!/usr/bin/env bash
mkdir -p /opt/data/spark
cat <<'EOF' > /opt/data/spark/run-meta.sh
#!/usr/bin/env bash
# Production automation script: run-meta.sh (spark-submit-wrapper-meta-sp / da124)
set -euo pipefail
LOG_PREFIX="[da124]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting run-meta.sh"
echo spark-submit LEGACY_DRIFT_DA124 /opt/jobs/meta.py
log "Completed run-meta.sh"
EOF
chmod 0644 /opt/data/spark/run-meta.sh
