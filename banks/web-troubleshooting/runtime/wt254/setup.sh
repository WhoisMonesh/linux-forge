#!/usr/bin/env bash
mkdir -p /opt/tomcat-fix-chat/conf
cat <<'EOF' > /opt/tomcat-fix-chat/conf/server.xml
Connector port="0"
EOF
