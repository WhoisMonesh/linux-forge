#!/usr/bin/env bash
mkdir -p /opt/data/spark
cat <<'EOF' > /opt/data/spark/run-adm.sh
#!/usr/bin/env bash
# Production automation script: run-adm.sh (spark-submit-wrapper-adm-spa / da064)
set -euo pipefail
LOG_PREFIX="[da064]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting run-adm.sh"
echo spark-submit LEGACY_DRIFT_DA064 /opt/jobs/adm.py
log "Completed run-adm.sh"
EOF
chmod 0644 /opt/data/spark/run-adm.sh
