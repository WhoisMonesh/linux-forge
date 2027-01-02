#!/usr/bin/env bash
mkdir -p /opt/data/spark
cat <<'EOF' > /opt/data/spark/run-hook.sh
#!/usr/bin/env bash
# Production automation script: run-hook.sh (spark-submit-wrapper-hook-sp / da110)
set -euo pipefail
LOG_PREFIX="[da110]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting run-hook.sh"
echo spark-submit legacy_etl_v1_dag /opt/jobs/hook.py
log "Completed run-hook.sh"
EOF
chmod 0644 /opt/data/spark/run-hook.sh
