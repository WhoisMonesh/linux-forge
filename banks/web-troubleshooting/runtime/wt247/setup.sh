#!/usr/bin/env bash
mkdir -p /opt/tomcat-fix-auth/conf
cat <<'EOF' > /opt/tomcat-fix-auth/conf/server.xml
Connector port="0"
EOF
