#!/usr/bin/env bash
mkdir -p /opt/tomcat-fix-export/conf
cat <<'EOF' > /opt/tomcat-fix-export/conf/server.xml
Connector port="0"
EOF
