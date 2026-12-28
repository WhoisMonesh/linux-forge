#!/usr/bin/env bash
mkdir -p /opt/tomcat-fix-export/bin
cat <<'EOF' > /opt/tomcat-fix-export/bin/setenv.sh
CATALINA_OPTS="-Xmx64m"
EOF
