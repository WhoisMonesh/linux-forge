#!/usr/bin/env bash
mkdir -p /opt/tomcat-fix-audit/conf
cat <<'EOF' > /opt/tomcat-fix-audit/conf/server.xml
Connector port="0"
EOF
