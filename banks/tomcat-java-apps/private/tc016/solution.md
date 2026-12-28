```bash
mkdir -p /opt/tomcat-cms/conf
cat <<'EOF' > /opt/tomcat-cms/conf/server.xml
<Connector port="8415" protocol="HTTP/1.1" maxThreads="200" connectionTimeout="20000" redirectPort="8443" />
EOF
```
