#!/usr/bin/env bash
mkdir -p /opt/tomcat-fix-helpdesk/bin
cat <<'EOF' > /opt/tomcat-fix-helpdesk/bin/setenv.sh
CATALINA_OPTS="-Xmx64m"
EOF
