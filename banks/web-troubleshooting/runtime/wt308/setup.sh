#!/usr/bin/env bash
mkdir -p /opt/tomcat-fix-files/bin
cat <<'EOF' > /opt/tomcat-fix-files/bin/setenv.sh
#!/usr/bin/env bash
# Tomcat JVM opts for files
export CATALINA_OPTS="-Xms64m -Xmx64m -XX:+UseG1GC"
EOF
