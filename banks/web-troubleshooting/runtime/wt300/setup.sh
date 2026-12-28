#!/usr/bin/env bash
mkdir -p /opt/tomcat-fix-data/bin
cat <<'EOF' > /opt/tomcat-fix-data/bin/setenv.sh
CATALINA_OPTS="-Xmx64m"
EOF
