#!/usr/bin/env bash
mkdir -p /opt/tomcat-fix-forum/bin
cat <<'EOF' > /opt/tomcat-fix-forum/bin/setenv.sh
CATALINA_OPTS="-Xmx64m"
EOF
