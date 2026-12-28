#!/usr/bin/env bash
mkdir -p /opt/data/spark
cat <<'EOF' > /opt/data/spark/run-git.sh
#!/usr/bin/env bash
# Production automation script: run-git.sh (spark-submit-wrapper-git-spa / da105)
set -euo pipefail
LOG_PREFIX="[da105]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting run-git.sh"
echo spark-submit LEGACY_DRIFT_DA105 /opt/jobs/git.py
log "Completed run-git.sh"
EOF
chmod 0644 /opt/data/spark/run-git.sh
