#!/usr/bin/env bash
mkdir -p /opt/data/spark
cat <<'EOF' > /opt/data/spark/run-map.sh
#!/usr/bin/env bash
# Production automation script: run-map.sh (spark-submit-wrapper-map-spa / da122)
set -euo pipefail
LOG_PREFIX="[da122]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting run-map.sh"
echo spark-submit LEGACY_DRIFT_DA122 /opt/jobs/map.py
log "Completed run-map.sh"
EOF
chmod 0644 /opt/data/spark/run-map.sh
