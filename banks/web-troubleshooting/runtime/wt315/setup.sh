#!/usr/bin/env bash
mkdir -p /opt/tomcat-fix-geo/bin
cat <<'EOF' > /opt/tomcat-fix-geo/bin/setenv.sh
CATALINA_OPTS="-Xmx64m"
EOF
