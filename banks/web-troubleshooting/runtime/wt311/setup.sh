#!/usr/bin/env bash
mkdir -p /opt/tomcat-fix-forms/bin
cat <<'EOF' > /opt/tomcat-fix-forms/bin/setenv.sh
CATALINA_OPTS="-Xmx64m"
EOF
