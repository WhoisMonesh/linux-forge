#!/usr/bin/env bash
mkdir -p /opt/tomcat-fix-helpdesk/conf
cat <<'EOF' > /opt/tomcat-fix-helpdesk/conf/server.xml
Connector port="0"
EOF
