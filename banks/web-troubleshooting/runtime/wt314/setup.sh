#!/usr/bin/env bash
mkdir -p /opt/tomcat-fix-gateway/bin
cat <<'EOF' > /opt/tomcat-fix-gateway/bin/setenv.sh
#!/usr/bin/env bash
# Tomcat JVM opts for gateway
export CATALINA_OPTS="-Xms64m -Xmx64m -XX:+UseG1GC"
EOF
