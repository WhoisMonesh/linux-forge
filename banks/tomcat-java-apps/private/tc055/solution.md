```bash
mkdir -p /opt/tomcat-metrics/conf
cat <<'EOF' > /opt/tomcat-metrics/conf/server.xml
<Connector port="8454" protocol="HTTP/1.1" maxThreads="200" connectionTimeout="20000" redirectPort="8443" />
EOF
```
