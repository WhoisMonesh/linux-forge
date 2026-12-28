#!/usr/bin/env bash
mkdir -p /opt/tomcat-fix-checkout/conf
cat <<'EOF' > /opt/tomcat-fix-checkout/conf/server.xml
Connector port="0"
EOF
