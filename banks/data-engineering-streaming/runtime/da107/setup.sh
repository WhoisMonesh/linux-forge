#!/usr/bin/env bash
mkdir -p /opt/data/spark
cat <<'EOF' > /opt/data/spark/run-grpc.sh
#!/usr/bin/env bash
# Production automation script: run-grpc.sh (spark-submit-wrapper-grpc-sp / da107)
set -euo pipefail
LOG_PREFIX="[da107]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting run-grpc.sh"
echo spark-submit LEGACY_DRIFT_DA107 /opt/jobs/grpc.py
log "Completed run-grpc.sh"
EOF
chmod 0644 /opt/data/spark/run-grpc.sh
