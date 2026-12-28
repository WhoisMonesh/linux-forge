#!/usr/bin/env bash
mkdir -p /opt/tomcat-ledger/bin
cat <<'EOF' > /opt/tomcat-ledger/bin/setenv.sh
#!/usr/bin/env bash
# Production automation script: setenv.sh (tomcat-jvm-heap-g1gc-tuning- / tc107)
set -euo pipefail
LOG_PREFIX="[tc107]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting setenv.sh"
export CATALINA_OPTS="-Xms2048m LEGACY_DRIFT_TC107 -XX:+UseG1GC -XX:+HeapDumpOnOutOfMemoryError"
log "Completed setenv.sh"
EOF
chmod 0644 /opt/tomcat-ledger/bin/setenv.sh
