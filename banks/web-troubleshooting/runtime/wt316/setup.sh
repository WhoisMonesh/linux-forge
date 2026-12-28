#!/usr/bin/env bash
mkdir -p /opt/tomcat-fix-graphql/bin
cat <<'EOF' > /opt/tomcat-fix-graphql/bin/setenv.sh
CATALINA_OPTS="-Xmx64m"
EOF
