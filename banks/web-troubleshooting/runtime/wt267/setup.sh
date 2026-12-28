#!/usr/bin/env bash
mkdir -p /opt/tomcat-fix-feed/conf
cat <<'EOF' > /opt/tomcat-fix-feed/conf/server.xml
Connector port="0"
EOF
