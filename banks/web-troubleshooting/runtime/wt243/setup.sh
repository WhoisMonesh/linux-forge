#!/usr/bin/env bash
mkdir -p /opt/tomcat-fix-analytics/conf
cat <<'EOF' > /opt/tomcat-fix-analytics/conf/server.xml
Connector port="0"
EOF
