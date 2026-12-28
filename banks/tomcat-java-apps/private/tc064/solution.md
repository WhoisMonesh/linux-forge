```bash
mkdir -p /opt/tomcat-api/bin
cat <<'EOF' > /opt/tomcat-api/bin/setenv.sh
#!/usr/bin/env bash
export CATALINA_OPTS="-Xms1280m -Xmx1280m -XX:+UseG1GC -XX:+HeapDumpOnOutOfMemoryError"
EOF
chmod +x /opt/tomcat-api/bin/setenv.sh
```
