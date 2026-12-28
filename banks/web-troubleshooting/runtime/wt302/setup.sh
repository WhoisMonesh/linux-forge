#!/usr/bin/env bash
mkdir -p /opt/tomcat-fix-downloads/bin
cat <<'EOF' > /opt/tomcat-fix-downloads/bin/setenv.sh
#!/usr/bin/env bash
# Tomcat JVM opts for downloads
export CATALINA_OPTS="-Xms64m -Xmx64m -XX:+UseG1GC"
EOF
