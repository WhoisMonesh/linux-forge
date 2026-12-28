#!/usr/bin/env bash
mkdir -p /opt/tomcat-fix-hr/bin
cat <<'EOF' > /opt/tomcat-fix-hr/bin/setenv.sh
CATALINA_OPTS="-Xmx64m"
EOF
