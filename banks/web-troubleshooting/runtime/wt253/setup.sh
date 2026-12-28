#!/usr/bin/env bash
mkdir -p /opt/tomcat-fix-cdn/conf
cat <<'EOF' > /opt/tomcat-fix-cdn/conf/server.xml
Connector port="0"
EOF
