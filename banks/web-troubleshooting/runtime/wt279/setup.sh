#!/usr/bin/env bash
mkdir -p /opt/tomcat-fix-hr/conf
cat <<'EOF' > /opt/tomcat-fix-hr/conf/server.xml
Connector port="0"
EOF
