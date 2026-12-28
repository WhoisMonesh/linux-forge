#!/usr/bin/env bash
mkdir -p /opt/tomcat-fix-grpc/bin
cat <<'EOF' > /opt/tomcat-fix-grpc/bin/setenv.sh
CATALINA_OPTS="-Xmx64m"
EOF
