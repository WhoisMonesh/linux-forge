```bash
mkdir -p /opt/tomcat-export/conf
cat <<'EOF' > /opt/tomcat-export/conf/server.xml
<Connector port="8425" protocol="HTTP/1.1" maxThreads="200" connectionTimeout="20000" redirectPort="8443" />
EOF
```
