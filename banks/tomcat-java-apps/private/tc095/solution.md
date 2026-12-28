```bash
mkdir -p /opt/tomcat-geo/bin
cat <<'EOF' > /opt/tomcat-geo/bin/setenv.sh
#!/usr/bin/env bash
export CATALINA_OPTS="-Xms1024m -Xmx1024m -XX:+UseG1GC -XX:+HeapDumpOnOutOfMemoryError"
EOF
chmod +x /opt/tomcat-geo/bin/setenv.sh
```
