#!/usr/bin/env bash
mkdir -p /opt/tomcat-fix-files/conf
cat <<'EOF' > /opt/tomcat-fix-files/conf/server.xml
Connector port="0"
EOF
