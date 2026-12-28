#!/usr/bin/env bash
mkdir -p /opt/tomcat-fix-flags/bin
cat <<'EOF' > /opt/tomcat-fix-flags/bin/setenv.sh
CATALINA_OPTS="-Xmx64m"
EOF
