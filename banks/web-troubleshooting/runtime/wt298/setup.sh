#!/usr/bin/env bash
mkdir -p /opt/tomcat-fix-crm/bin
cat <<'EOF' > /opt/tomcat-fix-crm/bin/setenv.sh
CATALINA_OPTS="-Xmx64m"
EOF
