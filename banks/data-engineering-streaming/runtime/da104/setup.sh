#!/usr/bin/env bash
mkdir -p /opt/data/spark
cat <<'EOF' > /opt/data/spark/run-geo.sh
#!/usr/bin/env bash
# Production automation script: run-geo.sh (spark-submit-wrapper-geo-spa / da104)
set -euo pipefail
LOG_PREFIX="[da104]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting run-geo.sh"
echo spark-submit LEGACY_DRIFT_DA104 /opt/jobs/geo.py
log "Completed run-geo.sh"
EOF
chmod 0644 /opt/data/spark/run-geo.sh
