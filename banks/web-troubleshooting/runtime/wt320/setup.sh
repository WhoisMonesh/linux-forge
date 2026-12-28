#!/usr/bin/env bash
mkdir -p /opt/tomcat-fix-identity/bin
cat <<'EOF' > /opt/tomcat-fix-identity/bin/setenv.sh
CATALINA_OPTS="-Xmx64m"
EOF
