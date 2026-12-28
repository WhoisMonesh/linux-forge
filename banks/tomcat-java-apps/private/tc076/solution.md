```bash
mkdir -p /opt/tomcat-cms/bin
cat <<'EOF' > /opt/tomcat-cms/bin/setenv.sh
#!/usr/bin/env bash
export CATALINA_OPTS="-Xms2304m -Xmx2304m -XX:+UseG1GC -XX:+HeapDumpOnOutOfMemoryError"
EOF
chmod +x /opt/tomcat-cms/bin/setenv.sh
```
