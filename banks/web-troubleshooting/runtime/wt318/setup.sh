#!/usr/bin/env bash
mkdir -p /opt/tomcat-fix-helpdesk/bin
cat <<'EOF' > /opt/tomcat-fix-helpdesk/bin/setenv.sh
#!/usr/bin/env bash
# Tomcat JVM opts for helpdesk
export CATALINA_OPTS="-Xms64m -Xmx64m -XX:+UseG1GC"
EOF
