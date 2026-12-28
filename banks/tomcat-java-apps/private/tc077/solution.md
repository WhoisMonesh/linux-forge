```bash
mkdir -p /opt/tomcat-config/bin
cat <<'EOF' > /opt/tomcat-config/bin/setenv.sh
#!/usr/bin/env bash
export CATALINA_OPTS="-Xms512m -Xmx512m -XX:+UseG1GC -XX:+HeapDumpOnOutOfMemoryError"
EOF
chmod +x /opt/tomcat-config/bin/setenv.sh
```
