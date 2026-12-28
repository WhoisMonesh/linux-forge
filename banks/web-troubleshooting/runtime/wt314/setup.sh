#!/usr/bin/env bash
mkdir -p /opt/tomcat-fix-gateway/bin
cat <<'EOF' > /opt/tomcat-fix-gateway/bin/setenv.sh
CATALINA_OPTS="-Xmx64m"
EOF
