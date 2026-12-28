#!/usr/bin/env bash
mkdir -p /opt/data/spark
cat <<'EOF' > /opt/data/spark/run-fed.sh
#!/usr/bin/env bash
# Production automation script: run-fed.sh (spark-submit-wrapper-fed-spa / da097)
set -euo pipefail
LOG_PREFIX="[da097]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting run-fed.sh"
echo spark-submit LEGACY_DRIFT_DA097 /opt/jobs/fed.py
log "Completed run-fed.sh"
EOF
chmod 0644 /opt/data/spark/run-fed.sh
