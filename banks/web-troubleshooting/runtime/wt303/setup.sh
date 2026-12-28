#!/usr/bin/env bash
mkdir -p /opt/tomcat-fix-email/bin
cat <<'EOF' > /opt/tomcat-fix-email/bin/setenv.sh
#!/usr/bin/env bash
# Tomcat JVM opts for email
export CATALINA_OPTS="-Xms64m -Xmx64m -XX:+UseG1GC"
EOF
