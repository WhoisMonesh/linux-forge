```bash
mkdir -p /opt/tomcat-checkout/conf
cat <<'EOF' > /opt/tomcat-checkout/conf/server.xml
<Connector port="8414" protocol="HTTP/1.1" maxThreads="200" connectionTimeout="20000" redirectPort="8443" />
EOF
```
