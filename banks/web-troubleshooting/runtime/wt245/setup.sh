#!/usr/bin/env bash
mkdir -p /opt/tomcat-fix-assets/conf
cat <<'EOF' > /opt/tomcat-fix-assets/conf/server.xml
Connector port="0"
EOF
