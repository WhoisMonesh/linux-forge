#!/usr/bin/env bash
mkdir -p /opt/tomcat-fix-finance/bin
cat <<'EOF' > /opt/tomcat-fix-finance/bin/setenv.sh
CATALINA_OPTS="-Xmx64m"
EOF
