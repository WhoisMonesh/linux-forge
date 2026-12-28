#!/usr/bin/env bash
mkdir -p /opt/tomcat-fix-flags/bin
cat <<'EOF' > /opt/tomcat-fix-flags/bin/setenv.sh
#!/usr/bin/env bash
# Tomcat JVM opts for flags
export CATALINA_OPTS="-Xms64m -Xmx64m -XX:+UseG1GC"
EOF
