#!/usr/bin/env bash
mkdir -p /opt/tomcat-fix-api/conf
cat <<'EOF' > /opt/tomcat-fix-api/conf/server.xml
Connector port="0"
EOF
