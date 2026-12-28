```bash
mkdir -p /opt/tomcat-config/conf
cat <<'EOF' > /opt/tomcat-config/conf/server.xml
<Connector port="8416" protocol="HTTP/1.1" maxThreads="200" connectionTimeout="20000" redirectPort="8443" />
EOF
```
