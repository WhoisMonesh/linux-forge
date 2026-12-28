```bash
mkdir -p /opt/tomcat-helpdesk/conf
cat <<'EOF' > /opt/tomcat-helpdesk/conf/server.xml
<Connector port="8437" protocol="HTTP/1.1" maxThreads="200" connectionTimeout="20000" redirectPort="8443" />
EOF
```
