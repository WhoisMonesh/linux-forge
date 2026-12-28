#!/usr/bin/env bash
mkdir -p /opt/tomcat-fix-billing/bin
cat <<'EOF' > /opt/tomcat-fix-billing/bin/setenv.sh
#!/usr/bin/env bash
# Tomcat JVM opts for billing
export CATALINA_OPTS="-Xms64m -Xmx64m -XX:+UseG1GC"
EOF
