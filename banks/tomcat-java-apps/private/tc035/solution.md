```bash
mkdir -p /opt/tomcat-geo/conf
cat <<'EOF' > /opt/tomcat-geo/conf/server.xml
<Connector port="8434" protocol="HTTP/1.1" maxThreads="200" connectionTimeout="20000" redirectPort="8443" />
EOF
```
