#!/usr/bin/env bash
mkdir -p /opt/tomcat-fix-accounts/bin
cat <<'EOF' > /opt/tomcat-fix-accounts/bin/setenv.sh
#!/usr/bin/env bash
# Tomcat JVM opts for accounts
export CATALINA_OPTS="-Xms64m -Xmx64m -XX:+UseG1GC"
EOF
