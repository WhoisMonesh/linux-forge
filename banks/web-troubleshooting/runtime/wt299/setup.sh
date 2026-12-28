#!/usr/bin/env bash
mkdir -p /opt/tomcat-fix-dashboard/bin
cat <<'EOF' > /opt/tomcat-fix-dashboard/bin/setenv.sh
#!/usr/bin/env bash
# Tomcat JVM opts for dashboard
export CATALINA_OPTS="-Xms64m -Xmx64m -XX:+UseG1GC"
EOF
