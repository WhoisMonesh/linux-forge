#!/usr/bin/env bash
mkdir -p /opt/tomcat-fix-downloads/conf
cat <<'EOF' > /opt/tomcat-fix-downloads/conf/server.xml
Connector port="0"
EOF
