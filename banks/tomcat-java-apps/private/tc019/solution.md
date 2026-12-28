```bash
mkdir -p /opt/tomcat-dashboard/conf
cat <<'EOF' > /opt/tomcat-dashboard/conf/server.xml
<Connector port="8418" protocol="HTTP/1.1" maxThreads="200" connectionTimeout="20000" redirectPort="8443" />
EOF
```
