#!/usr/bin/env bash
mkdir -p /opt/tomcat-fix-config/conf
cat <<'EOF' > /opt/tomcat-fix-config/conf/server.xml
Connector port="0"
EOF
