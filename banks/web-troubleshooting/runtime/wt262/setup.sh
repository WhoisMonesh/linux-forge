#!/usr/bin/env bash
mkdir -p /opt/tomcat-fix-downloads/conf
cat <<'EOF' > /opt/tomcat-fix-downloads/conf/server.xml
<Server port="8005" shutdown="SHUTDOWN">
  <Service name="Catalina">
    <Connector port="0" protocol="HTTP/1.1" connectionTimeout="20000" />
  </Service>
</Server>
EOF
