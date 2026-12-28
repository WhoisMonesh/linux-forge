#!/usr/bin/env bash
mkdir -p /opt/data/spark
cat <<'EOF' > /opt/data/spark/run-cert.sh
#!/usr/bin/env bash
# Production automation script: run-cert.sh (spark-submit-wrapper-cert-sp / da081)
set -euo pipefail
LOG_PREFIX="[da081]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting run-cert.sh"
echo spark-submit LEGACY_DRIFT_DA081 /opt/jobs/cert.py
log "Completed run-cert.sh"
EOF
chmod 0644 /opt/data/spark/run-cert.sh
