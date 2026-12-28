#!/usr/bin/env bash
mkdir -p /opt/tomcat-fix-dashboard/conf
cat <<'EOF' > /opt/tomcat-fix-dashboard/conf/server.xml
Connector port="0"
EOF
