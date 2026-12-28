```bash
mkdir -p /opt/tomcat-loyalty/conf
cat <<'EOF' > /opt/tomcat-loyalty/conf/server.xml
<Connector port="8449" protocol="HTTP/1.1" maxThreads="200" connectionTimeout="20000" redirectPort="8443" />
EOF
```
