```bash
mkdir -p /opt/tomcat-docs/bin
cat <<'EOF' > /opt/tomcat-docs/bin/setenv.sh
#!/usr/bin/env bash
export CATALINA_OPTS="-Xms1536m -Xmx1536m -XX:+UseG1GC -XX:+HeapDumpOnOutOfMemoryError"
EOF
chmod +x /opt/tomcat-docs/bin/setenv.sh
```
