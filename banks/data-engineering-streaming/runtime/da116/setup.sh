#!/usr/bin/env bash
mkdir -p /opt/data/spark
cat <<'EOF' > /opt/data/spark/run-inv.sh
#!/usr/bin/env bash
# Production automation script: run-inv.sh (spark-submit-wrapper-inv-spa / da116)
set -euo pipefail
LOG_PREFIX="[da116]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting run-inv.sh"
echo spark-submit LEGACY_DRIFT_DA116 /opt/jobs/inv.py
log "Completed run-inv.sh"
EOF
chmod 0644 /opt/data/spark/run-inv.sh
