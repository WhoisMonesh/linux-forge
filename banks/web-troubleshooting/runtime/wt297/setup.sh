#!/usr/bin/env bash
mkdir -p /opt/tomcat-fix-config/bin
cat <<'EOF' > /opt/tomcat-fix-config/bin/setenv.sh
CATALINA_OPTS="-Xmx64m"
EOF
