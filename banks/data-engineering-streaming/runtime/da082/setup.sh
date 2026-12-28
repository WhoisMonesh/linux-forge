#!/usr/bin/env bash
mkdir -p /opt/data/spark
cat <<'EOF' > /opt/data/spark/run-chat.sh
#!/usr/bin/env bash
# Production automation script: run-chat.sh (spark-submit-wrapper-chat-sp / da082)
set -euo pipefail
LOG_PREFIX="[da082]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting run-chat.sh"
echo spark-submit LEGACY_DRIFT_DA082 /opt/jobs/chat.py
log "Completed run-chat.sh"
EOF
chmod 0644 /opt/data/spark/run-chat.sh
