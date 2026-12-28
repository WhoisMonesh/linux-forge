#!/usr/bin/env bash
mkdir -p /opt/tomcat-fix-feed/bin
cat <<'EOF' > /opt/tomcat-fix-feed/bin/setenv.sh
CATALINA_OPTS="-Xmx64m"
EOF
