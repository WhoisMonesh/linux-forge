```bash
mkdir -p /opt/tomcat-data/conf
cat <<'EOF' > /opt/tomcat-data/conf/server.xml
<Connector port="8419" protocol="HTTP/1.1" maxThreads="200" connectionTimeout="20000" redirectPort="8443" />
EOF
```
