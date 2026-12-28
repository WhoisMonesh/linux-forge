```bash
mkdir -p /opt/tomcat-members/conf
cat <<'EOF' > /opt/tomcat-members/conf/server.xml
<Connector port="8453" protocol="HTTP/1.1" maxThreads="200" connectionTimeout="20000" redirectPort="8443" />
EOF
```
