#!/usr/bin/env bash
mkdir -p /opt/data/spark
cat <<'EOF' > /opt/data/spark/run-gql.sh
#!/usr/bin/env bash
# Production automation script: run-gql.sh (spark-submit-wrapper-gql-spa / da106)
set -euo pipefail
LOG_PREFIX="[da106]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting run-gql.sh"
echo spark-submit LEGACY_DRIFT_DA106 /opt/jobs/gql.py
log "Completed run-gql.sh"
EOF
chmod 0644 /opt/data/spark/run-gql.sh
