#!/usr/bin/env bash
mkdir -p /opt/tomcat-fix-accounts/conf
cat <<'EOF' > /opt/tomcat-fix-accounts/conf/server.xml
Connector port="0"
EOF
