#!/usr/bin/env bash
mkdir -p /opt/tomcat-fix-cart/bin
cat <<'EOF' > /opt/tomcat-fix-cart/bin/setenv.sh
CATALINA_OPTS="-Xmx64m"
EOF
