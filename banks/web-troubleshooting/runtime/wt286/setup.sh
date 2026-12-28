#!/usr/bin/env bash
mkdir -p /opt/tomcat-fix-audit/bin
cat <<'EOF' > /opt/tomcat-fix-audit/bin/setenv.sh
#!/usr/bin/env bash
# Tomcat JVM opts for audit
export CATALINA_OPTS="-Xms64m -Xmx64m -XX:+UseG1GC"
EOF
