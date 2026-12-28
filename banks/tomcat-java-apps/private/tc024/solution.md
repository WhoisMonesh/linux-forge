```bash
mkdir -p /opt/tomcat-erp/conf
cat <<'EOF' > /opt/tomcat-erp/conf/server.xml
<Connector port="8423" protocol="HTTP/1.1" maxThreads="200" connectionTimeout="20000" redirectPort="8443" />
EOF
```
