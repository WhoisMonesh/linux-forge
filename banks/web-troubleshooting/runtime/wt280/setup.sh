#!/usr/bin/env bash
mkdir -p /opt/tomcat-fix-identity/conf
cat <<'EOF' > /opt/tomcat-fix-identity/conf/server.xml
Connector port="0"
EOF
