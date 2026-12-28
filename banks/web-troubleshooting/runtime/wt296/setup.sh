#!/usr/bin/env bash
mkdir -p /opt/tomcat-fix-cms/bin
cat <<'EOF' > /opt/tomcat-fix-cms/bin/setenv.sh
CATALINA_OPTS="-Xmx64m"
EOF
