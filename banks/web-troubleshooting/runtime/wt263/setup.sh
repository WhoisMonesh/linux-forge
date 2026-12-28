#!/usr/bin/env bash
mkdir -p /opt/tomcat-fix-email/conf
cat <<'EOF' > /opt/tomcat-fix-email/conf/server.xml
Connector port="0"
EOF
