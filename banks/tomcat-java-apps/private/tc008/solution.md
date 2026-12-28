```bash
mkdir -p /opt/tomcat-billing/conf
cat <<'EOF' > /opt/tomcat-billing/conf/server.xml
<Connector port="8407" protocol="HTTP/1.1" maxThreads="200" connectionTimeout="20000" redirectPort="8443" />
EOF
```
