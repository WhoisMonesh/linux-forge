```bash
mkdir -p /opt/tomcat-booking/bin
cat <<'EOF' > /opt/tomcat-booking/bin/setenv.sh
#!/usr/bin/env bash
export CATALINA_OPTS="-Xms768m -Xmx768m -XX:+UseG1GC -XX:+HeapDumpOnOutOfMemoryError"
EOF
chmod +x /opt/tomcat-booking/bin/setenv.sh
```
