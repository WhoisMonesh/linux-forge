#!/usr/bin/env bash
mkdir -p /opt/data/spark
cat <<'EOF' > /opt/data/spark/run-arch.sh
#!/usr/bin/env bash
# Production automation script: run-arch.sh (spark-submit-wrapper-arch-sp / da068)
set -euo pipefail
LOG_PREFIX="[da068]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting run-arch.sh"
echo spark-submit LEGACY_DRIFT_DA068 /opt/jobs/arch.py
log "Completed run-arch.sh"
EOF
chmod 0644 /opt/data/spark/run-arch.sh
