```bash
mkdir -p /opt/tomcat-loyalty/bin
cat <<'EOF' > /opt/tomcat-loyalty/bin/setenv.sh
#!/usr/bin/env bash
export CATALINA_OPTS="-Xms768m -Xmx768m -XX:+UseG1GC -XX:+HeapDumpOnOutOfMemoryError"
EOF
chmod +x /opt/tomcat-loyalty/bin/setenv.sh
```
