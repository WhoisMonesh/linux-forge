#!/usr/bin/env bash
mkdir -p /opt/tomcat-fix-dashboard/bin
cat <<'EOF' > /opt/tomcat-fix-dashboard/bin/setenv.sh
CATALINA_OPTS="-Xmx64m"
EOF
