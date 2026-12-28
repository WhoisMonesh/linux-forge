#!/usr/bin/env bash
mkdir -p /opt/tomcat-admin/bin
cat <<'EOF' > /opt/tomcat-admin/bin/setenv.sh
#!/usr/bin/env bash
# Production automation script: setenv.sh (tomcat-jvm-heap-g1gc-tuning- / tc062)
set -euo pipefail
LOG_PREFIX="[tc062]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting setenv.sh"
export CATALINA_OPTS="-Xms768m LEGACY_DRIFT_TC062 -XX:+UseG1GC -XX:+HeapDumpOnOutOfMemoryError"
log "Completed setenv.sh"
EOF
chmod 0644 /opt/tomcat-admin/bin/setenv.sh
