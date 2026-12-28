#!/usr/bin/env bash
mkdir -p /opt/tomcat-fix-checkout/bin
cat <<'EOF' > /opt/tomcat-fix-checkout/bin/setenv.sh
#!/usr/bin/env bash
# Tomcat JVM opts for checkout
export CATALINA_OPTS="-Xms64m -Xmx64m -XX:+UseG1GC"
EOF
