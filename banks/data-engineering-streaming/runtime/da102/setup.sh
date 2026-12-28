#!/usr/bin/env bash
mkdir -p /opt/data/spark
cat <<'EOF' > /opt/data/spark/run-form.sh
#!/usr/bin/env bash
# Production automation script: run-form.sh (spark-submit-wrapper-form-sp / da102)
set -euo pipefail
LOG_PREFIX="[da102]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting run-form.sh"
echo spark-submit LEGACY_DRIFT_DA102 /opt/jobs/form.py
log "Completed run-form.sh"
EOF
chmod 0644 /opt/data/spark/run-form.sh
