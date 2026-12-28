```bash
mkdir -p /opt/tomcat-dashboard/bin
cat <<'EOF' > /opt/tomcat-dashboard/bin/setenv.sh
#!/usr/bin/env bash
export CATALINA_OPTS="-Xms1024m -Xmx1024m -XX:+UseG1GC -XX:+HeapDumpOnOutOfMemoryError"
EOF
chmod +x /opt/tomcat-dashboard/bin/setenv.sh
```
