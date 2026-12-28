#!/usr/bin/env bash
mkdir -p /opt/tomcat-fix-graphql/conf
cat <<'EOF' > /opt/tomcat-fix-graphql/conf/server.xml
Connector port="0"
EOF
