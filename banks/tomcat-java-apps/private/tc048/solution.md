```bash
mkdir -p /opt/tomcat-legal/conf
cat <<'EOF' > /opt/tomcat-legal/conf/server.xml
<Connector port="8447" protocol="HTTP/1.1" maxThreads="200" connectionTimeout="20000" redirectPort="8443" />
EOF
```
