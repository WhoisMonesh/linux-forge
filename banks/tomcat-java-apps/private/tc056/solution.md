```bash
mkdir -p /opt/tomcat-mobile/conf
cat <<'EOF' > /opt/tomcat-mobile/conf/server.xml
<Connector port="8455" protocol="HTTP/1.1" maxThreads="200" connectionTimeout="20000" redirectPort="8443" />
EOF
```
