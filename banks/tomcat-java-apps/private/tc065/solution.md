```bash
mkdir -p /opt/tomcat-assets/bin
cat <<'EOF' > /opt/tomcat-assets/bin/setenv.sh
#!/usr/bin/env bash
export CATALINA_OPTS="-Xms1536m -Xmx1536m -XX:+UseG1GC -XX:+HeapDumpOnOutOfMemoryError"
EOF
chmod +x /opt/tomcat-assets/bin/setenv.sh
```
