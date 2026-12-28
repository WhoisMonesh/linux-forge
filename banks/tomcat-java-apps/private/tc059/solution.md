```bash
mkdir -p /opt/tomcat-orders/conf
cat <<'EOF' > /opt/tomcat-orders/conf/server.xml
<Connector port="8458" protocol="HTTP/1.1" maxThreads="200" connectionTimeout="20000" redirectPort="8443" />
EOF
```
