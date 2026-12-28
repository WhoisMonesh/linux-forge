#!/usr/bin/env bash
mkdir -p /opt/data/spark
cat <<'EOF' > /opt/data/spark/run-hr.sh
#!/usr/bin/env bash
# Production automation script: run-hr.sh (spark-submit-wrapper-hr-spar / da111)
set -euo pipefail
LOG_PREFIX="[da111]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting run-hr.sh"
echo spark-submit LEGACY_DRIFT_DA111 /opt/jobs/hr.py
log "Completed run-hr.sh"
EOF
chmod 0644 /opt/data/spark/run-hr.sh
