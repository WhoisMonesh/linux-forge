#!/usr/bin/env bash
mkdir -p /opt/tomcat-fix-config/bin
cat <<'EOF' > /opt/tomcat-fix-config/bin/setenv.sh
#!/usr/bin/env bash
# Tomcat JVM opts for config
export CATALINA_OPTS="-Xms64m -Xmx64m -XX:+UseG1GC"
EOF
