```bash
mkdir -p /opt/tomcat-kiosk/conf
cat <<'EOF' > /opt/tomcat-kiosk/conf/server.xml
<Connector port="8445" protocol="HTTP/1.1" maxThreads="200" connectionTimeout="20000" redirectPort="8443" />
EOF
```
