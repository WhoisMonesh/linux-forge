```bash
mkdir -p /opt/tomcat-blog/conf
cat <<'EOF' > /opt/tomcat-blog/conf/server.xml
<Connector port="8408" protocol="HTTP/1.1" maxThreads="200" connectionTimeout="20000" redirectPort="8443" />
EOF
```
