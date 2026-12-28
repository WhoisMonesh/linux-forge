#!/usr/bin/env bash
mkdir -p /opt/tomcat-fix-cart/conf
cat <<'EOF' > /opt/tomcat-fix-cart/conf/server.xml
Connector port="0"
EOF
