#!/usr/bin/env bash
mkdir -p /opt/data/spark
cat <<'EOF' > /opt/data/spark/run-mail.sh
#!/usr/bin/env bash
# Production automation script: run-mail.sh (spark-submit-wrapper-mail-sp / da121)
set -euo pipefail
LOG_PREFIX="[da121]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting run-mail.sh"
echo spark-submit LEGACY_DRIFT_DA121 /opt/jobs/mail.py
log "Completed run-mail.sh"
EOF
chmod 0644 /opt/data/spark/run-mail.sh
