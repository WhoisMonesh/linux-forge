#!/usr/bin/env bash
mkdir -p /opt/data/spark
cat <<'EOF' > /opt/data/spark/run-kiosk.sh
#!/usr/bin/env bash
# Production automation script: run-kiosk.sh (spark-submit-wrapper-kiosk-s / da119)
set -euo pipefail
LOG_PREFIX="[da119]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting run-kiosk.sh"
echo spark-submit LEGACY_DRIFT_DA119 /opt/jobs/kiosk.py
log "Completed run-kiosk.sh"
EOF
chmod 0644 /opt/data/spark/run-kiosk.sh
