```bash
mkdir -p /opt/tomcat-analytics/conf
cat <<'EOF' > /opt/tomcat-analytics/conf/server.xml
<Connector port="8402" protocol="HTTP/1.1" maxThreads="200" connectionTimeout="20000" redirectPort="8443" />
EOF
```
