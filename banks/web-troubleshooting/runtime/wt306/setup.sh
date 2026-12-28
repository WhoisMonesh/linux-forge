#!/usr/bin/env bash
mkdir -p /opt/tomcat-fix-export/bin
cat <<'EOF' > /opt/tomcat-fix-export/bin/setenv.sh
#!/usr/bin/env bash
# Tomcat JVM opts for export
export CATALINA_OPTS="-Xms64m -Xmx64m -XX:+UseG1GC"
EOF
