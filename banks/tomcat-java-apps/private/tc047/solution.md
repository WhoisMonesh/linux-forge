```bash
mkdir -p /opt/tomcat-ledger/conf
cat <<'EOF' > /opt/tomcat-ledger/conf/server.xml
<Connector port="8446" protocol="HTTP/1.1" maxThreads="200" connectionTimeout="20000" redirectPort="8443" />
EOF
```
