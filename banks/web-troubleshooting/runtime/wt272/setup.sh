#!/usr/bin/env bash
mkdir -p /opt/tomcat-fix-forum/conf
cat <<'EOF' > /opt/tomcat-fix-forum/conf/server.xml
Connector port="0"
EOF
