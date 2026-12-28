#!/usr/bin/env bash
mkdir -p /opt/tomcat-fix-catalog/bin
cat <<'EOF' > /opt/tomcat-fix-catalog/bin/setenv.sh
#!/usr/bin/env bash
# Tomcat JVM opts for catalog
export CATALINA_OPTS="-Xms64m -Xmx64m -XX:+UseG1GC"
EOF
