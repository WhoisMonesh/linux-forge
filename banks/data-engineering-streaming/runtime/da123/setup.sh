#!/usr/bin/env bash
mkdir -p /opt/data/spark
cat <<'EOF' > /opt/data/spark/run-mesh.sh
#!/usr/bin/env bash
# Production automation script: run-mesh.sh (spark-submit-wrapper-mesh-sp / da123)
set -euo pipefail
LOG_PREFIX="[da123]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting run-mesh.sh"
echo spark-submit LEGACY_DRIFT_DA123 /opt/jobs/mesh.py
log "Completed run-mesh.sh"
EOF
chmod 0644 /opt/data/spark/run-mesh.sh
