```bash
mkdir -p /opt/tomcat-finance/conf
cat <<'EOF' > /opt/tomcat-finance/conf/server.xml
<Connector port="8428" protocol="HTTP/1.1" maxThreads="200" connectionTimeout="20000" redirectPort="8443" />
EOF
```
