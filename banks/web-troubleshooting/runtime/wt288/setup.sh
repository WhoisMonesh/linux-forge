#!/usr/bin/env bash
mkdir -p /opt/tomcat-fix-billing/bin
cat <<'EOF' > /opt/tomcat-fix-billing/bin/setenv.sh
CATALINA_OPTS="-Xmx64m"
EOF
