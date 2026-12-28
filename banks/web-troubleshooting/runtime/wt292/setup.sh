#!/usr/bin/env bash
mkdir -p /opt/tomcat-fix-catalog/bin
cat <<'EOF' > /opt/tomcat-fix-catalog/bin/setenv.sh
CATALINA_OPTS="-Xmx64m"
EOF
