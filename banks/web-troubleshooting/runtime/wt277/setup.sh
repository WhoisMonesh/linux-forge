#!/usr/bin/env bash
mkdir -p /opt/tomcat-fix-grpc/conf
cat <<'EOF' > /opt/tomcat-fix-grpc/conf/server.xml
Connector port="0"
EOF
