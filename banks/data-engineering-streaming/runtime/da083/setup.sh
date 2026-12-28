#!/usr/bin/env bash
mkdir -p /opt/data/spark
cat <<'EOF' > /opt/data/spark/run-ci.sh
#!/usr/bin/env bash
# Production automation script: run-ci.sh (spark-submit-wrapper-ci-spar / da083)
set -euo pipefail
LOG_PREFIX="[da083]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting run-ci.sh"
echo spark-submit LEGACY_DRIFT_DA083 /opt/jobs/ci.py
log "Completed run-ci.sh"
EOF
chmod 0644 /opt/data/spark/run-ci.sh
