#!/usr/bin/env bash
mkdir -p /opt/data/spark
cat <<'EOF' > /opt/data/spark/run-acct.sh
#!/usr/bin/env bash
# Production automation script: run-acct.sh (spark-submit-wrapper-acct-sp / da063)
set -euo pipefail
LOG_PREFIX="[da063]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting run-acct.sh"
echo spark-submit LEGACY_DRIFT_DA063 /opt/jobs/acct.py
log "Completed run-acct.sh"
EOF
chmod 0644 /opt/data/spark/run-acct.sh
