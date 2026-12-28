#!/usr/bin/env bash
mkdir -p /opt/tomcat-fix-booking/conf
cat <<'EOF' > /opt/tomcat-fix-booking/conf/server.xml
Connector port="0"
EOF
