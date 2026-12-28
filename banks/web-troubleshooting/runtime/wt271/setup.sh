#!/usr/bin/env bash
mkdir -p /opt/tomcat-fix-forms/conf
cat <<'EOF' > /opt/tomcat-fix-forms/conf/server.xml
Connector port="0"
EOF
