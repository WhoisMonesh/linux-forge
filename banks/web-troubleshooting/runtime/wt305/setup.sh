#!/usr/bin/env bash
mkdir -p /opt/tomcat-fix-events/bin
cat <<'EOF' > /opt/tomcat-fix-events/bin/setenv.sh
CATALINA_OPTS="-Xmx64m"
EOF
