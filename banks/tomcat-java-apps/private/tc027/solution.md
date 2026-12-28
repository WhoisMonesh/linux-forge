```bash
mkdir -p /opt/tomcat-feed/conf
cat <<'EOF' > /opt/tomcat-feed/conf/server.xml
<Connector port="8426" protocol="HTTP/1.1" maxThreads="200" connectionTimeout="20000" redirectPort="8443" />
EOF
```
