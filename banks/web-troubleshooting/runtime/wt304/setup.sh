#!/usr/bin/env bash
mkdir -p /opt/tomcat-fix-erp/bin
cat <<'EOF' > /opt/tomcat-fix-erp/bin/setenv.sh
#!/usr/bin/env bash
# Tomcat JVM opts for erp
export CATALINA_OPTS="-Xms64m -Xmx64m -XX:+UseG1GC"
EOF
