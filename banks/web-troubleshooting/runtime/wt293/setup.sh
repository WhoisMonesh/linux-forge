#!/usr/bin/env bash
mkdir -p /opt/tomcat-fix-cdn/bin
cat <<'EOF' > /opt/tomcat-fix-cdn/bin/setenv.sh
CATALINA_OPTS="-Xmx64m"
EOF
