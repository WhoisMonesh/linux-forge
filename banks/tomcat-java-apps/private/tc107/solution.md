```bash
mkdir -p /opt/tomcat-ledger/bin
cat <<'EOF' > /opt/tomcat-ledger/bin/setenv.sh
#!/usr/bin/env bash
export CATALINA_OPTS="-Xms2048m -Xmx2048m -XX:+UseG1GC -XX:+HeapDumpOnOutOfMemoryError"
EOF
chmod +x /opt/tomcat-ledger/bin/setenv.sh
```
