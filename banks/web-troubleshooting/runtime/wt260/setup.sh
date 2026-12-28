#!/usr/bin/env bash
mkdir -p /opt/tomcat-fix-data/conf
cat <<'EOF' > /opt/tomcat-fix-data/conf/server.xml
Connector port="0"
EOF
