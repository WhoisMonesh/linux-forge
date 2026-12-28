#!/usr/bin/env bash
mkdir -p /opt/data/spark
cat <<'EOF' > /opt/data/spark/run-docs.sh
#!/usr/bin/env bash
# Production automation script: run-docs.sh (spark-submit-wrapper-docs-sp / da092)
set -euo pipefail
LOG_PREFIX="[da092]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting run-docs.sh"
echo spark-submit LEGACY_DRIFT_DA092 /opt/jobs/docs.py
log "Completed run-docs.sh"
EOF
chmod 0644 /opt/data/spark/run-docs.sh
