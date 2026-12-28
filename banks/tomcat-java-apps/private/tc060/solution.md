```bash
mkdir -p /opt/tomcat-partner/conf
cat <<'EOF' > /opt/tomcat-partner/conf/server.xml
<Connector port="8459" protocol="HTTP/1.1" maxThreads="200" connectionTimeout="20000" redirectPort="8443" />
EOF
```
