#!/usr/bin/env bash
mkdir -p /opt/data/spark
cat <<'EOF' > /opt/data/spark/run-dns.sh
#!/usr/bin/env bash
# Production automation script: run-dns.sh (spark-submit-wrapper-dns-spa / da091)
set -euo pipefail
LOG_PREFIX="[da091]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting run-dns.sh"
echo spark-submit LEGACY_DRIFT_DA091 /opt/jobs/dns.py
log "Completed run-dns.sh"
EOF
chmod 0644 /opt/data/spark/run-dns.sh
