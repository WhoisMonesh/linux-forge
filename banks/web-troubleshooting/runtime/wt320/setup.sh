#!/usr/bin/env bash
mkdir -p /opt/tomcat-fix-identity/bin
cat <<'EOF' > /opt/tomcat-fix-identity/bin/setenv.sh
#!/usr/bin/env bash
# Tomcat JVM opts for identity
export CATALINA_OPTS="-Xms64m -Xmx64m -XX:+UseG1GC"
EOF
