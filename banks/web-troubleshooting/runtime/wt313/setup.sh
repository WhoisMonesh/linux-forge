#!/usr/bin/env bash
mkdir -p /opt/tomcat-fix-fraud/bin
cat <<'EOF' > /opt/tomcat-fix-fraud/bin/setenv.sh
#!/usr/bin/env bash
# Tomcat JVM opts for fraud
export CATALINA_OPTS="-Xms64m -Xmx64m -XX:+UseG1GC"
EOF
