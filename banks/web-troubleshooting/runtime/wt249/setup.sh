#!/usr/bin/env bash
mkdir -p /opt/tomcat-fix-blog/conf
cat <<'EOF' > /opt/tomcat-fix-blog/conf/server.xml
Connector port="0"
EOF
