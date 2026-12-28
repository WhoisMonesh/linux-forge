```bash
mkdir -p /opt/tomcat-events/conf
cat <<'EOF' > /opt/tomcat-events/conf/server.xml
<Connector port="8424" protocol="HTTP/1.1" maxThreads="200" connectionTimeout="20000" redirectPort="8443" />
EOF
```
