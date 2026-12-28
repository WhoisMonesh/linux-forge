```bash
mkdir -p /opt/tomcat-inventory/conf
cat <<'EOF' > /opt/tomcat-inventory/conf/server.xml
<Connector port="8442" protocol="HTTP/1.1" maxThreads="200" connectionTimeout="20000" redirectPort="8443" />
EOF
```
