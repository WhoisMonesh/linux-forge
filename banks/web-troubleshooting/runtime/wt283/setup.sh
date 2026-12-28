#!/usr/bin/env bash
mkdir -p /opt/tomcat-fix-analytics/bin
cat <<'EOF' > /opt/tomcat-fix-analytics/bin/setenv.sh
CATALINA_OPTS="-Xmx64m"
EOF
