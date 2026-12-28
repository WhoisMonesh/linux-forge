#!/usr/bin/env bash
mkdir -p /opt/tomcat-fix-booking/bin
cat <<'EOF' > /opt/tomcat-fix-booking/bin/setenv.sh
CATALINA_OPTS="-Xmx64m"
EOF
