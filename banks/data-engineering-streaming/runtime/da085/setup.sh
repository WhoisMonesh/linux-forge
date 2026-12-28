#!/usr/bin/env bash
mkdir -p /opt/data/spark
cat <<'EOF' > /opt/data/spark/run-cms.sh
#!/usr/bin/env bash
# Production automation script: run-cms.sh (spark-submit-wrapper-cms-spa / da085)
set -euo pipefail
LOG_PREFIX="[da085]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting run-cms.sh"
echo spark-submit LEGACY_DRIFT_DA085 /opt/jobs/cms.py
log "Completed run-cms.sh"
EOF
chmod 0644 /opt/data/spark/run-cms.sh
