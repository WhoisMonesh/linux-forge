#!/usr/bin/env bash
mkdir -p /opt/tomcat-fix-hr/bin
cat <<'EOF' > /opt/tomcat-fix-hr/bin/setenv.sh
#!/usr/bin/env bash
# Tomcat JVM opts for hr
export CATALINA_OPTS="-Xms64m -Xmx64m -XX:+UseG1GC"
EOF
