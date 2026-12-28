```bash
mkdir -p /opt/tomcat-catalog/conf
cat <<'EOF' > /opt/tomcat-catalog/conf/server.xml
<Connector port="8411" protocol="HTTP/1.1" maxThreads="200" connectionTimeout="20000" redirectPort="8443" />
EOF
```
