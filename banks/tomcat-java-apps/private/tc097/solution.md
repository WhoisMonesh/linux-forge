```bash
mkdir -p /opt/tomcat-grpc/bin
cat <<'EOF' > /opt/tomcat-grpc/bin/setenv.sh
#!/usr/bin/env bash
export CATALINA_OPTS="-Xms1536m -Xmx1536m -XX:+UseG1GC -XX:+HeapDumpOnOutOfMemoryError"
EOF
chmod +x /opt/tomcat-grpc/bin/setenv.sh
```
