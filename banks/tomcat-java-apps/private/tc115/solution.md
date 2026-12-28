```bash
mkdir -p /opt/tomcat-metrics/bin
cat <<'EOF' > /opt/tomcat-metrics/bin/setenv.sh
#!/usr/bin/env bash
export CATALINA_OPTS="-Xms2048m -Xmx2048m -XX:+UseG1GC -XX:+HeapDumpOnOutOfMemoryError"
EOF
chmod +x /opt/tomcat-metrics/bin/setenv.sh
```
