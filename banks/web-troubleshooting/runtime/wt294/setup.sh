#!/usr/bin/env bash
mkdir -p /opt/tomcat-fix-chat/bin
cat <<'EOF' > /opt/tomcat-fix-chat/bin/setenv.sh
#!/usr/bin/env bash
# Tomcat JVM opts for chat
export CATALINA_OPTS="-Xms64m -Xmx64m -XX:+UseG1GC"
EOF
