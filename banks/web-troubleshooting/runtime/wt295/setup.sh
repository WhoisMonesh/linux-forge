#!/usr/bin/env bash
mkdir -p /opt/tomcat-fix-checkout/bin
cat <<'EOF' > /opt/tomcat-fix-checkout/bin/setenv.sh
CATALINA_OPTS="-Xmx64m"
EOF
