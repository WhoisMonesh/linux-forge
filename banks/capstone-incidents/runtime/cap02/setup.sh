#!/usr/bin/env bash
mkdir -p /opt/tomcat/bin /opt/tomcat/conf /etc/systemd/system
cat <<'EOF' > /opt/tomcat/bin/setenv.sh
#!/usr/bin/env bash
# Seeded: {{.node}} | {{.env}} | INC-{{.ticket}}
export CATALINA_OPTS="-Xms512m -Xmx128m -XX:+UseG1GC"
EOF
chmod 644 /opt/tomcat/bin/setenv.sh
cat <<'EOF' > /opt/tomcat/conf/server.xml
<?xml version="1.0" encoding="UTF-8"?>
<Server port="8005" shutdown="SHUTDOWN">
  <Service name="Catalina">
    <Connector port="19999" protocol="HTTP/1.1" connectionTimeout="20000" />
  </Service>
</Server>
EOF
cat <<'EOF' > /etc/systemd/system/tomcat-app.service
[Unit]
Description=Production Tomcat App Server
After=network.target

[Service]
Type=forking
ExecStart=/opt/tomcat/bin/startup.sh
Restart=no

[Install]
WantedBy=multi-user.target
EOF
