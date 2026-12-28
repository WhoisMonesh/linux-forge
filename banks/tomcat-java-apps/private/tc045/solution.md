```bash
mkdir -p /opt/tomcat-jobs/conf
cat <<'EOF' > /opt/tomcat-jobs/conf/server.xml
<Connector port="8444" protocol="HTTP/1.1" maxThreads="200" connectionTimeout="20000" redirectPort="8443" />
EOF
```
