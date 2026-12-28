#!/usr/bin/env bash
mkdir -p /opt/tomcat-fix-grpc/bin
cat <<'EOF' > /opt/tomcat-fix-grpc/bin/setenv.sh
#!/usr/bin/env bash
# Tomcat JVM opts for grpc
export CATALINA_OPTS="-Xms64m -Xmx64m -XX:+UseG1GC"
EOF
