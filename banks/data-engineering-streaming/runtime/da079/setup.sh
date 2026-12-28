#!/usr/bin/env bash
mkdir -p /opt/data/spark
cat <<'EOF' > /opt/data/spark/run-cart.sh
#!/usr/bin/env bash
# Production automation script: run-cart.sh (spark-submit-wrapper-cart-sp / da079)
set -euo pipefail
LOG_PREFIX="[da079]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting run-cart.sh"
echo spark-submit LEGACY_DRIFT_DA079 /opt/jobs/cart.py
log "Completed run-cart.sh"
EOF
chmod 0644 /opt/data/spark/run-cart.sh
