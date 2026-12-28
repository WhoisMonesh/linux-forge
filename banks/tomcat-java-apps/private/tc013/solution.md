```bash
mkdir -p /opt/tomcat-cdn/conf
cat <<'EOF' > /opt/tomcat-cdn/conf/server.xml
<Connector port="8412" protocol="HTTP/1.1" maxThreads="200" connectionTimeout="20000" redirectPort="8443" />
EOF
```
