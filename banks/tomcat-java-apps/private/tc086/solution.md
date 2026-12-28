```bash
mkdir -p /opt/tomcat-export/bin
cat <<'EOF' > /opt/tomcat-export/bin/setenv.sh
#!/usr/bin/env bash
export CATALINA_OPTS="-Xms768m -Xmx768m -XX:+UseG1GC -XX:+HeapDumpOnOutOfMemoryError"
EOF
chmod +x /opt/tomcat-export/bin/setenv.sh
```
