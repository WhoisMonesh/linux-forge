```bash
mkdir -p /opt/tomcat-identity/bin
cat <<'EOF' > /opt/tomcat-identity/bin/setenv.sh
#!/usr/bin/env bash
export CATALINA_OPTS="-Xms2304m -Xmx2304m -XX:+UseG1GC -XX:+HeapDumpOnOutOfMemoryError"
EOF
chmod +x /opt/tomcat-identity/bin/setenv.sh
```
