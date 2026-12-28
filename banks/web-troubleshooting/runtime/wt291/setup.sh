#!/usr/bin/env bash
mkdir -p /opt/tomcat-fix-cart/bin
cat <<'EOF' > /opt/tomcat-fix-cart/bin/setenv.sh
#!/usr/bin/env bash
# Tomcat JVM opts for cart
export CATALINA_OPTS="-Xms64m -Xmx64m -XX:+UseG1GC"
EOF
