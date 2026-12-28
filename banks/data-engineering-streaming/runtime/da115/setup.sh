#!/usr/bin/env bash
mkdir -p /opt/data/spark
cat <<'EOF' > /opt/data/spark/run-ing.sh
#!/usr/bin/env bash
# Production automation script: run-ing.sh (spark-submit-wrapper-ing-spa / da115)
set -euo pipefail
LOG_PREFIX="[da115]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting run-ing.sh"
echo spark-submit LEGACY_DRIFT_DA115 /opt/jobs/ing.py
log "Completed run-ing.sh"
EOF
chmod 0644 /opt/data/spark/run-ing.sh
