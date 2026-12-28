```bash
mkdir -p /opt/tomcat-identity/conf
cat <<'EOF' > /opt/tomcat-identity/conf/server.xml
<Connector port="8439" protocol="HTTP/1.1" maxThreads="200" connectionTimeout="20000" redirectPort="8443" />
EOF
```
