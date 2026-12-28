#!/usr/bin/env bash
mkdir -p /opt/tomcat-fix-analytics/bin
cat <<'EOF' > /opt/tomcat-fix-analytics/bin/setenv.sh
#!/usr/bin/env bash
# Tomcat JVM opts for analytics
export CATALINA_OPTS="-Xms64m -Xmx64m -XX:+UseG1GC"
EOF
