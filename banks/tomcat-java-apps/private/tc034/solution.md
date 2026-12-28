```bash
mkdir -p /opt/tomcat-gateway/conf
cat <<'EOF' > /opt/tomcat-gateway/conf/server.xml
<Connector port="8433" protocol="HTTP/1.1" maxThreads="200" connectionTimeout="20000" redirectPort="8443" />
EOF
```
