#!/usr/bin/env bash
mkdir -p /opt/tomcat-fix-cms/bin
cat <<'EOF' > /opt/tomcat-fix-cms/bin/setenv.sh
#!/usr/bin/env bash
# Tomcat JVM opts for cms
export CATALINA_OPTS="-Xms64m -Xmx64m -XX:+UseG1GC"
EOF
