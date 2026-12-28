```bash
mkdir -p /opt/tomcat-members/bin
cat <<'EOF' > /opt/tomcat-members/bin/setenv.sh
#!/usr/bin/env bash
export CATALINA_OPTS="-Xms1792m -Xmx1792m -XX:+UseG1GC -XX:+HeapDumpOnOutOfMemoryError"
EOF
chmod +x /opt/tomcat-members/bin/setenv.sh
```
