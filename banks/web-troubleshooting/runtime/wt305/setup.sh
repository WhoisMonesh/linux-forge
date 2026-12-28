#!/usr/bin/env bash
mkdir -p /opt/tomcat-fix-events/bin
cat <<'EOF' > /opt/tomcat-fix-events/bin/setenv.sh
#!/usr/bin/env bash
# Tomcat JVM opts for events
export CATALINA_OPTS="-Xms64m -Xmx64m -XX:+UseG1GC"
EOF
