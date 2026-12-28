#!/usr/bin/env bash
mkdir -p /opt/tomcat-fix-audit/bin
cat <<'EOF' > /opt/tomcat-fix-audit/bin/setenv.sh
CATALINA_OPTS="-Xmx64m"
EOF
