```bash
mkdir -p /opt/tomcat-forum/conf
cat <<'EOF' > /opt/tomcat-forum/conf/server.xml
<Connector port="8431" protocol="HTTP/1.1" maxThreads="200" connectionTimeout="20000" redirectPort="8443" />
EOF
```
