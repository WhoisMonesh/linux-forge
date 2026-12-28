#!/usr/bin/env bash
mkdir -p /opt/data/spark
cat <<'EOF' > /opt/data/spark/run-idx.sh
#!/usr/bin/env bash
# Production automation script: run-idx.sh (spark-submit-wrapper-idx-spa / da113)
set -euo pipefail
LOG_PREFIX="[da113]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting run-idx.sh"
echo spark-submit LEGACY_DRIFT_DA113 /opt/jobs/idx.py
log "Completed run-idx.sh"
EOF
chmod 0644 /opt/data/spark/run-idx.sh
