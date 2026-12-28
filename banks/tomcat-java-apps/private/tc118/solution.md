```bash
mkdir -p /opt/tomcat-oauth/bin
cat <<'EOF' > /opt/tomcat-oauth/bin/setenv.sh
#!/usr/bin/env bash
export CATALINA_OPTS="-Xms768m -Xmx768m -XX:+UseG1GC -XX:+HeapDumpOnOutOfMemoryError"
EOF
chmod +x /opt/tomcat-oauth/bin/setenv.sh
```
