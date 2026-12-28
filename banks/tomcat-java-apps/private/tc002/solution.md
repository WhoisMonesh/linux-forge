```bash
mkdir -p /opt/tomcat-admin/conf
cat <<'EOF' > /opt/tomcat-admin/conf/server.xml
<Connector port="8401" protocol="HTTP/1.1" maxThreads="200" connectionTimeout="20000" redirectPort="8443" />
EOF
```
