```bash
mkdir -p /opt/tomcat-accounts/conf
cat <<'EOF' > /opt/tomcat-accounts/conf/server.xml
<Connector port="8400" protocol="HTTP/1.1" maxThreads="200" connectionTimeout="20000" redirectPort="8443" />
EOF
```
