#!/usr/bin/env bash
mkdir -p /opt/tomcat-fix-crm/bin
cat <<'EOF' > /opt/tomcat-fix-crm/bin/setenv.sh
#!/usr/bin/env bash
# Tomcat JVM opts for crm
export CATALINA_OPTS="-Xms64m -Xmx64m -XX:+UseG1GC"
EOF
