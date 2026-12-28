#!/usr/bin/env bash
mkdir -p /opt/data/spark
cat <<'EOF' > /opt/data/spark/run-file.sh
#!/usr/bin/env bash
# Production automation script: run-file.sh (spark-submit-wrapper-file-sp / da098)
set -euo pipefail
LOG_PREFIX="[da098]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting run-file.sh"
echo spark-submit LEGACY_DRIFT_DA098 /opt/jobs/file.py
log "Completed run-file.sh"
EOF
chmod 0644 /opt/data/spark/run-file.sh
