```bash
mkdir -p /opt/tomcat-assets/conf
cat <<'EOF' > /opt/tomcat-assets/conf/server.xml
<Connector port="8404" protocol="HTTP/1.1" maxThreads="200" connectionTimeout="20000" redirectPort="8443" />
EOF
```
