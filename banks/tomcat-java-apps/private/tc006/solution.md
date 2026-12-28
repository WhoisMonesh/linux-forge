```bash
mkdir -p /opt/tomcat-audit/conf
cat <<'EOF' > /opt/tomcat-audit/conf/server.xml
<Connector port="8405" protocol="HTTP/1.1" maxThreads="200" connectionTimeout="20000" redirectPort="8443" />
EOF
```
