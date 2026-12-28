#!/usr/bin/env bash
mkdir -p /opt/tomcat-fix-files/bin
cat <<'EOF' > /opt/tomcat-fix-files/bin/setenv.sh
CATALINA_OPTS="-Xmx64m"
EOF
