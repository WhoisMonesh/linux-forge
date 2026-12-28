```bash
mkdir -p /opt/tomcat-links/conf
cat <<'EOF' > /opt/tomcat-links/conf/server.xml
<Connector port="8448" protocol="HTTP/1.1" maxThreads="200" connectionTimeout="20000" redirectPort="8443" />
EOF
```
