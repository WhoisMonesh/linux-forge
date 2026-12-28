#!/usr/bin/env bash
mkdir -p /opt/data/spark
cat <<'EOF' > /opt/data/spark/run-ha.sh
#!/usr/bin/env bash
# Production automation script: run-ha.sh (spark-submit-wrapper-ha-spar / da109)
set -euo pipefail
LOG_PREFIX="[da109]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting run-ha.sh"
echo spark-submit LEGACY_DRIFT_DA109 /opt/jobs/ha.py
log "Completed run-ha.sh"
EOF
chmod 0644 /opt/data/spark/run-ha.sh
