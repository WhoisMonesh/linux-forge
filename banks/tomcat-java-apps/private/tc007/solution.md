```bash
mkdir -p /opt/tomcat-auth/conf
cat <<'EOF' > /opt/tomcat-auth/conf/server.xml
<Connector port="8406" protocol="HTTP/1.1" maxThreads="200" connectionTimeout="20000" redirectPort="8443" />
EOF
```
