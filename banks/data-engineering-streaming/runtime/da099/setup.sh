#!/usr/bin/env bash
mkdir -p /opt/data/spark
cat <<'EOF' > /opt/data/spark/run-fin.sh
#!/usr/bin/env bash
# Production automation script: run-fin.sh (spark-submit-wrapper-fin-spa / da099)
set -euo pipefail
LOG_PREFIX="[da099]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting run-fin.sh"
echo spark-submit LEGACY_DRIFT_DA099 /opt/jobs/fin.py
log "Completed run-fin.sh"
EOF
chmod 0644 /opt/data/spark/run-fin.sh
