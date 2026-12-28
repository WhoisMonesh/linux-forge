#!/usr/bin/env bash
mkdir -p /opt/data/spark
cat <<'EOF' > /opt/data/spark/run-img.sh
#!/usr/bin/env bash
# Production automation script: run-img.sh (spark-submit-wrapper-img-spa / da114)
set -euo pipefail
LOG_PREFIX="[da114]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting run-img.sh"
echo spark-submit LEGACY_DRIFT_DA114 /opt/jobs/img.py
log "Completed run-img.sh"
EOF
chmod 0644 /opt/data/spark/run-img.sh
