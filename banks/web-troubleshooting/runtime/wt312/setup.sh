#!/usr/bin/env bash
mkdir -p /opt/tomcat-fix-forum/bin
cat <<'EOF' > /opt/tomcat-fix-forum/bin/setenv.sh
#!/usr/bin/env bash
# Tomcat JVM opts for forum
export CATALINA_OPTS="-Xms64m -Xmx64m -XX:+UseG1GC"
EOF
