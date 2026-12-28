#!/usr/bin/env bash
mkdir -p /opt/data/spark
cat <<'EOF' > /opt/data/spark/run-boot.sh
#!/usr/bin/env bash
# Production automation script: run-boot.sh (spark-submit-wrapper-boot-sp / da075)
set -euo pipefail
LOG_PREFIX="[da075]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting run-boot.sh"
echo spark-submit LEGACY_DRIFT_DA075 /opt/jobs/boot.py
log "Completed run-boot.sh"
EOF
chmod 0644 /opt/data/spark/run-boot.sh
