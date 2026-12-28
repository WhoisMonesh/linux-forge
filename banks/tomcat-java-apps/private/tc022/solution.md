```bash
mkdir -p /opt/tomcat-downloads/conf
cat <<'EOF' > /opt/tomcat-downloads/conf/server.xml
<Connector port="8421" protocol="HTTP/1.1" maxThreads="200" connectionTimeout="20000" redirectPort="8443" />
EOF
```
