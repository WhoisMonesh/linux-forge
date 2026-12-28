#!/usr/bin/env bash
mkdir -p /opt/data/spark
cat <<'EOF' > /opt/data/spark/run-fw.sh
#!/usr/bin/env bash
# Production automation script: run-fw.sh (spark-submit-wrapper-fw-spar / da103)
set -euo pipefail
LOG_PREFIX="[da103]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting run-fw.sh"
echo spark-submit LEGACY_DRIFT_DA103 /opt/jobs/fw.py
log "Completed run-fw.sh"
EOF
chmod 0644 /opt/data/spark/run-fw.sh
