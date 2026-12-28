#!/usr/bin/env bash
mkdir -p /opt/tomcat-fix-cms/conf
cat <<'EOF' > /opt/tomcat-fix-cms/conf/server.xml
Connector port="0"
EOF
