#!/usr/bin/env bash
mkdir -p /opt/tomcat-fix-finance/bin
cat <<'EOF' > /opt/tomcat-fix-finance/bin/setenv.sh
#!/usr/bin/env bash
# Tomcat JVM opts for finance
export CATALINA_OPTS="-Xms64m -Xmx64m -XX:+UseG1GC"
EOF
