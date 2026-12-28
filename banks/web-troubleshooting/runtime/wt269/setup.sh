#!/usr/bin/env bash
mkdir -p /opt/tomcat-fix-finance/conf
cat <<'EOF' > /opt/tomcat-fix-finance/conf/server.xml
Connector port="0"
EOF
