#!/usr/bin/env bash
mkdir -p /opt/tomcat-export/bin
cat <<'EOF' > /opt/tomcat-export/bin/setenv.sh
#!/usr/bin/env bash
# Production automation script: setenv.sh (tomcat-jvm-heap-g1gc-tuning- / tc086)
set -euo pipefail
LOG_PREFIX="[tc086]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting setenv.sh"
export CATALINA_OPTS="-Xms768m LEGACY_DRIFT_TC086 -XX:+UseG1GC -XX:+HeapDumpOnOutOfMemoryError"
log "Completed setenv.sh"
EOF
chmod 0644 /opt/tomcat-export/bin/setenv.sh
