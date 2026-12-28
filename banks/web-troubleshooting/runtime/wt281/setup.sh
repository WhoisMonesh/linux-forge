#!/usr/bin/env bash
mkdir -p /opt/tomcat-fix-accounts/bin
cat <<'EOF' > /opt/tomcat-fix-accounts/bin/setenv.sh
CATALINA_OPTS="-Xmx64m"
EOF
