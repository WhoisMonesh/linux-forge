#!/usr/bin/env bash
mkdir -p /opt/tomcat-fix-downloads/bin
cat <<'EOF' > /opt/tomcat-fix-downloads/bin/setenv.sh
CATALINA_OPTS="-Xmx64m"
EOF
