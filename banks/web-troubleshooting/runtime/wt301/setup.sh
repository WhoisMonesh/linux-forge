#!/usr/bin/env bash
mkdir -p /opt/tomcat-fix-docs/bin
cat <<'EOF' > /opt/tomcat-fix-docs/bin/setenv.sh
CATALINA_OPTS="-Xmx64m"
EOF
