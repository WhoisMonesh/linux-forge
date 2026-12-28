#!/usr/bin/env bash
mkdir -p /opt/tomcat-fix-assets/bin
cat <<'EOF' > /opt/tomcat-fix-assets/bin/setenv.sh
#!/usr/bin/env bash
# Tomcat JVM opts for assets
export CATALINA_OPTS="-Xms64m -Xmx64m -XX:+UseG1GC"
EOF
