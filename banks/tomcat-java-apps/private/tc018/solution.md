```bash
mkdir -p /opt/tomcat-crm/conf
cat <<'EOF' > /opt/tomcat-crm/conf/server.xml
<Connector port="8417" protocol="HTTP/1.1" maxThreads="200" connectionTimeout="20000" redirectPort="8443" />
EOF
```
