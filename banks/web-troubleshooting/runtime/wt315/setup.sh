#!/usr/bin/env bash
mkdir -p /opt/tomcat-fix-geo/bin
cat <<'EOF' > /opt/tomcat-fix-geo/bin/setenv.sh
#!/usr/bin/env bash
# Tomcat JVM opts for geo
export CATALINA_OPTS="-Xms64m -Xmx64m -XX:+UseG1GC"
EOF
