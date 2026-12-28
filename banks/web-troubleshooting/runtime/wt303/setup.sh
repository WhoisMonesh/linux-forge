#!/usr/bin/env bash
mkdir -p /opt/tomcat-fix-email/bin
cat <<'EOF' > /opt/tomcat-fix-email/bin/setenv.sh
CATALINA_OPTS="-Xmx64m"
EOF
