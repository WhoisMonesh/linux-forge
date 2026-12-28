#!/usr/bin/env bash
mkdir -p /opt/tomcat-fix-catalog/conf
cat <<'EOF' > /opt/tomcat-fix-catalog/conf/server.xml
Connector port="0"
EOF
