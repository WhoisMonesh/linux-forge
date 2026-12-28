```bash
mkdir -p /opt/tomcat-docs/conf
cat <<'EOF' > /opt/tomcat-docs/conf/server.xml
<Connector port="8420" protocol="HTTP/1.1" maxThreads="200" connectionTimeout="20000" redirectPort="8443" />
EOF
```
