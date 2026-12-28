#!/usr/bin/env bash
mkdir -p /opt/tomcat-fix-billing/conf
cat <<'EOF' > /opt/tomcat-fix-billing/conf/server.xml
Connector port="0"
EOF
