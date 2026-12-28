```bash
mkdir -p /opt/tomcat-grpc/conf
cat <<'EOF' > /opt/tomcat-grpc/conf/server.xml
<Connector port="8436" protocol="HTTP/1.1" maxThreads="200" connectionTimeout="20000" redirectPort="8443" />
EOF
```
