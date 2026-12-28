#!/usr/bin/env bash
mkdir -p /opt/tomcat-fix-blog/bin
cat <<'EOF' > /opt/tomcat-fix-blog/bin/setenv.sh
CATALINA_OPTS="-Xmx64m"
EOF
