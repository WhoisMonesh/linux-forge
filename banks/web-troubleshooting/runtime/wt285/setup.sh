#!/usr/bin/env bash
mkdir -p /opt/tomcat-fix-assets/bin
cat <<'EOF' > /opt/tomcat-fix-assets/bin/setenv.sh
CATALINA_OPTS="-Xmx64m"
EOF
