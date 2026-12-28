#!/usr/bin/env bash
mkdir -p /opt/data/spark
cat <<'EOF' > /opt/data/spark/run-key.sh
#!/usr/bin/env bash
# Production automation script: run-key.sh (spark-submit-wrapper-key-spa / da118)
set -euo pipefail
LOG_PREFIX="[da118]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting run-key.sh"
echo spark-submit LEGACY_DRIFT_DA118 /opt/jobs/key.py
log "Completed run-key.sh"
EOF
chmod 0644 /opt/data/spark/run-key.sh
