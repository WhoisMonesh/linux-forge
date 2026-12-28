```bash
mkdir -p /opt/tomcat-forms/conf
cat <<'EOF' > /opt/tomcat-forms/conf/server.xml
<Connector port="8430" protocol="HTTP/1.1" maxThreads="200" connectionTimeout="20000" redirectPort="8443" />
EOF
```
