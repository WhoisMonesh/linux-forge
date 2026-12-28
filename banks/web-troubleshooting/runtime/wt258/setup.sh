#!/usr/bin/env bash
mkdir -p /opt/tomcat-fix-crm/conf
cat <<'EOF' > /opt/tomcat-fix-crm/conf/server.xml
Connector port="0"
EOF
