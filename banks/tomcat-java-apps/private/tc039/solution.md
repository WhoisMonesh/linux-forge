```bash
mkdir -p /opt/tomcat-hr/conf
cat <<'EOF' > /opt/tomcat-hr/conf/server.xml
<Connector port="8438" protocol="HTTP/1.1" maxThreads="200" connectionTimeout="20000" redirectPort="8443" />
EOF
```
