#!/usr/bin/env bash
mkdir -p /opt/tomcat-fix-erp/bin
cat <<'EOF' > /opt/tomcat-fix-erp/bin/setenv.sh
CATALINA_OPTS="-Xmx64m"
EOF
