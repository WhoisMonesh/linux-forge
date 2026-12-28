```bash
mkdir -p /opt/tomcat-accounts/bin
cat <<'EOF' > /opt/tomcat-accounts/bin/setenv.sh
#!/usr/bin/env bash
export CATALINA_OPTS="-Xms512m -Xmx512m -XX:+UseG1GC -XX:+HeapDumpOnOutOfMemoryError"
EOF
chmod +x /opt/tomcat-accounts/bin/setenv.sh
```
