#!/usr/bin/env bash
mkdir -p /opt/tomcat-fix-docs/bin
cat <<'EOF' > /opt/tomcat-fix-docs/bin/setenv.sh
#!/usr/bin/env bash
# Tomcat JVM opts for docs
export CATALINA_OPTS="-Xms64m -Xmx64m -XX:+UseG1GC"
EOF
