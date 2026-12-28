#!/usr/bin/env bash
mkdir -p /opt/data/spark
cat <<'EOF' > /opt/data/spark/run-iam.sh
#!/usr/bin/env bash
# Production automation script: run-iam.sh (spark-submit-wrapper-iam-spa / da112)
set -euo pipefail
LOG_PREFIX="[da112]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting run-iam.sh"
echo spark-submit LEGACY_DRIFT_DA112 /opt/jobs/iam.py
log "Completed run-iam.sh"
EOF
chmod 0644 /opt/data/spark/run-iam.sh
