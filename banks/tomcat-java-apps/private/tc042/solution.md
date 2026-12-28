```bash
mkdir -p /opt/tomcat-ingest/conf
cat <<'EOF' > /opt/tomcat-ingest/conf/server.xml
<Connector port="8441" protocol="HTTP/1.1" maxThreads="200" connectionTimeout="20000" redirectPort="8443" />
EOF
```
