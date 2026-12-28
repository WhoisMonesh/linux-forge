```bash
mkdir -p /opt/tomcat-booking/conf
cat <<'EOF' > /opt/tomcat-booking/conf/server.xml
<Connector port="8409" protocol="HTTP/1.1" maxThreads="200" connectionTimeout="20000" redirectPort="8443" />
EOF
```
