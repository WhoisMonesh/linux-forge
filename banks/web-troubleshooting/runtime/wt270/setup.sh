#!/usr/bin/env bash
mkdir -p /opt/tomcat-fix-flags/conf
cat <<'EOF' > /opt/tomcat-fix-flags/conf/server.xml
Connector port="0"
EOF
