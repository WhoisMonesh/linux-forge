#!/usr/bin/env bash
mkdir -p /opt/tomcat-fix-admin/bin
cat <<'EOF' > /opt/tomcat-fix-admin/bin/setenv.sh
#!/usr/bin/env bash
# Tomcat JVM opts for admin
export CATALINA_OPTS="-Xms64m -Xmx64m -XX:+UseG1GC"
EOF
