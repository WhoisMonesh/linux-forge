#!/usr/bin/env bash
mkdir -p /opt/tomcat-fix-graphql/bin
cat <<'EOF' > /opt/tomcat-fix-graphql/bin/setenv.sh
#!/usr/bin/env bash
# Tomcat JVM opts for graphql
export CATALINA_OPTS="-Xms64m -Xmx64m -XX:+UseG1GC"
EOF
