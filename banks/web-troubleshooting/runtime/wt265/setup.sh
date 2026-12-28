#!/usr/bin/env bash
mkdir -p /opt/tomcat-fix-events/conf
cat <<'EOF' > /opt/tomcat-fix-events/conf/server.xml
Connector port="0"
EOF
