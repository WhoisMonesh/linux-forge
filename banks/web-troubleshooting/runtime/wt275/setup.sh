#!/usr/bin/env bash
mkdir -p /opt/tomcat-fix-geo/conf
cat <<'EOF' > /opt/tomcat-fix-geo/conf/server.xml
Connector port="0"
EOF
