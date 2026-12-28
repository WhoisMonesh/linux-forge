```bash
mkdir -p /opt/tomcat-notify/conf
cat <<'EOF' > /opt/tomcat-notify/conf/server.xml
<Connector port="8456" protocol="HTTP/1.1" maxThreads="200" connectionTimeout="20000" redirectPort="8443" />
EOF
```
