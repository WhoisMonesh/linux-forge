#!/usr/bin/env bash
mkdir -p /opt/tomcat-fix-admin/conf
cat <<'EOF' > /opt/tomcat-fix-admin/conf/server.xml
Connector port="0"
EOF
