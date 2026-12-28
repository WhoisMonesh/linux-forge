#!/usr/bin/env bash
mkdir -p /opt/tomcat-fix-erp/conf
cat <<'EOF' > /opt/tomcat-fix-erp/conf/server.xml
Connector port="0"
EOF
