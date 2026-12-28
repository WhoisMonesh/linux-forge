#!/usr/bin/env bash
mkdir -p /opt/data/spark
cat <<'EOF' > /opt/data/spark/run-bak.sh
#!/usr/bin/env bash
# Production automation script: run-bak.sh (spark-submit-wrapper-bak-spa / da071)
set -euo pipefail
LOG_PREFIX="[da071]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting run-bak.sh"
echo spark-submit LEGACY_DRIFT_DA071 /opt/jobs/bak.py
log "Completed run-bak.sh"
EOF
chmod 0644 /opt/data/spark/run-bak.sh
