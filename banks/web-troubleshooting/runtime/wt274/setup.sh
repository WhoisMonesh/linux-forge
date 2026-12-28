#!/usr/bin/env bash
mkdir -p /opt/tomcat-fix-gateway/conf
cat <<'EOF' > /opt/tomcat-fix-gateway/conf/server.xml
Connector port="0"
EOF
