#!/usr/bin/env bash
mkdir -p /opt/data/spark
cat <<'EOF' > /opt/data/spark/run-flag.sh
#!/usr/bin/env bash
# Production automation script: run-flag.sh (spark-submit-wrapper-flag-sp / da100)
set -euo pipefail
LOG_PREFIX="[da100]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting run-flag.sh"
echo spark-submit LEGACY_DRIFT_DA100 /opt/jobs/flag.py
log "Completed run-flag.sh"
EOF
chmod 0644 /opt/data/spark/run-flag.sh
