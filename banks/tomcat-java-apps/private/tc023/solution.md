```bash
mkdir -p /opt/tomcat-email/conf
cat <<'EOF' > /opt/tomcat-email/conf/server.xml
<Connector port="8422" protocol="HTTP/1.1" maxThreads="200" connectionTimeout="20000" redirectPort="8443" />
EOF
```
