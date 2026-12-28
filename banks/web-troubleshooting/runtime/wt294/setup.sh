#!/usr/bin/env bash
mkdir -p /opt/tomcat-fix-chat/bin
cat <<'EOF' > /opt/tomcat-fix-chat/bin/setenv.sh
CATALINA_OPTS="-Xmx64m"
EOF
