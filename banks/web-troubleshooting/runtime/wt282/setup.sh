#!/usr/bin/env bash
mkdir -p /opt/tomcat-fix-admin/bin
cat <<'EOF' > /opt/tomcat-fix-admin/bin/setenv.sh
CATALINA_OPTS="-Xmx64m"
EOF
