#!/usr/bin/env bash
mkdir -p /opt/data/spark
cat <<'EOF' > /opt/data/spark/run-auth.sh
#!/usr/bin/env bash
# Production automation script: run-auth.sh (spark-submit-wrapper-auth-sp / da069)
set -euo pipefail
LOG_PREFIX="[da069]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting run-auth.sh"
echo spark-submit LEGACY_DRIFT_DA069 /opt/jobs/auth.py
log "Completed run-auth.sh"
EOF
chmod 0644 /opt/data/spark/run-auth.sh
