```bash
mkdir -p /opt/tomcat-cart/bin
cat <<'EOF' > /opt/tomcat-cart/bin/setenv.sh
#!/usr/bin/env bash
export CATALINA_OPTS="-Xms1024m -Xmx1024m -XX:+UseG1GC -XX:+HeapDumpOnOutOfMemoryError"
EOF
chmod +x /opt/tomcat-cart/bin/setenv.sh
```
