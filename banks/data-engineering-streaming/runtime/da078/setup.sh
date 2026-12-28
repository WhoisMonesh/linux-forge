#!/usr/bin/env bash
mkdir -p /opt/data/spark
cat <<'EOF' > /opt/data/spark/run-calc.sh
#!/usr/bin/env bash
# Production automation script: run-calc.sh (spark-submit-wrapper-calc-sp / da078)
set -euo pipefail
LOG_PREFIX="[da078]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting run-calc.sh"
echo spark-submit LEGACY_DRIFT_DA078 /opt/jobs/calc.py
log "Completed run-calc.sh"
EOF
chmod 0644 /opt/data/spark/run-calc.sh
