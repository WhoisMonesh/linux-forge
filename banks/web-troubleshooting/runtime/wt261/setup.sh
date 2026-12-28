#!/usr/bin/env bash
mkdir -p /opt/tomcat-fix-docs/conf
cat <<'EOF' > /opt/tomcat-fix-docs/conf/server.xml
Connector port="0"
EOF
