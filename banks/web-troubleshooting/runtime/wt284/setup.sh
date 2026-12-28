#!/usr/bin/env bash
mkdir -p /opt/tomcat-fix-api/bin
cat <<'EOF' > /opt/tomcat-fix-api/bin/setenv.sh
CATALINA_OPTS="-Xmx64m"
EOF
