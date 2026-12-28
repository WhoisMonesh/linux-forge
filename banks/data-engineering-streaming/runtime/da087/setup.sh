#!/usr/bin/env bash
mkdir -p /opt/data/spark
cat <<'EOF' > /opt/data/spark/run-crm.sh
#!/usr/bin/env bash
# Production automation script: run-crm.sh (spark-submit-wrapper-crm-spa / da087)
set -euo pipefail
LOG_PREFIX="[da087]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting run-crm.sh"
echo spark-submit LEGACY_DRIFT_DA087 /opt/jobs/crm.py
log "Completed run-crm.sh"
EOF
chmod 0644 /opt/data/spark/run-crm.sh
