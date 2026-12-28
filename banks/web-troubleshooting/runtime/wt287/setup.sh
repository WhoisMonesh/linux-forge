#!/usr/bin/env bash
mkdir -p /opt/tomcat-fix-auth/bin
cat <<'EOF' > /opt/tomcat-fix-auth/bin/setenv.sh
CATALINA_OPTS="-Xmx64m"
EOF
