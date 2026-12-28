```bash
mkdir -p /opt/tomcat-mail/conf
cat <<'EOF' > /opt/tomcat-mail/conf/server.xml
<Connector port="8450" protocol="HTTP/1.1" maxThreads="200" connectionTimeout="20000" redirectPort="8443" />
EOF
```
