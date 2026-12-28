#!/usr/bin/env bash
mkdir -p /opt/tomcat-fix-data/bin
cat <<'EOF' > /opt/tomcat-fix-data/bin/setenv.sh
#!/usr/bin/env bash
# Tomcat JVM opts for data
export CATALINA_OPTS="-Xms64m -Xmx64m -XX:+UseG1GC"
EOF
