#!/usr/bin/env bash
mkdir -p /opt/tomcat-fix-fraud/bin
cat <<'EOF' > /opt/tomcat-fix-fraud/bin/setenv.sh
CATALINA_OPTS="-Xmx64m"
EOF
