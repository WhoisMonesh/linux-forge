#!/usr/bin/env bash
mkdir -p /opt/data/spark
cat <<'EOF' > /opt/data/spark/run-cli.sh
#!/usr/bin/env bash
# Production automation script: run-cli.sh (spark-submit-wrapper-cli-spa / da084)
set -euo pipefail
LOG_PREFIX="[da084]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting run-cli.sh"
echo spark-submit LEGACY_DRIFT_DA084 /opt/jobs/cli.py
log "Completed run-cli.sh"
EOF
chmod 0644 /opt/data/spark/run-cli.sh
