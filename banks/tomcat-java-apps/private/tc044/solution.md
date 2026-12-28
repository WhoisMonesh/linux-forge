```bash
mkdir -p /opt/tomcat-invoice/conf
cat <<'EOF' > /opt/tomcat-invoice/conf/server.xml
<Connector port="8443" protocol="HTTP/1.1" maxThreads="200" connectionTimeout="20000" redirectPort="8443" />
EOF
```
