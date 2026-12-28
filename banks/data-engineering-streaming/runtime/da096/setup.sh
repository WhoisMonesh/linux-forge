#!/usr/bin/env bash
mkdir -p /opt/data/spark
cat <<'EOF' > /opt/data/spark/run-exp.sh
#!/usr/bin/env bash
# Production automation script: run-exp.sh (spark-submit-wrapper-exp-spa / da096)
set -euo pipefail
LOG_PREFIX="[da096]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting run-exp.sh"
echo spark-submit LEGACY_DRIFT_DA096 /opt/jobs/exp.py
log "Completed run-exp.sh"
EOF
chmod 0644 /opt/data/spark/run-exp.sh
