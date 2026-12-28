#!/usr/bin/env bash
mkdir -p /opt/tomcat-fix-blog/bin
cat <<'EOF' > /opt/tomcat-fix-blog/bin/setenv.sh
#!/usr/bin/env bash
# Tomcat JVM opts for blog
export CATALINA_OPTS="-Xms64m -Xmx64m -XX:+UseG1GC"
EOF
