```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/tomcat-api.service
[Unit]
Description=Apache Tomcat for api
After=network.target
[Service]
Type=forking
User=tomcat
ExecStart=/opt/tomcat-api/bin/startup.sh
ExecStop=/opt/tomcat-api/bin/shutdown.sh
Restart=on-failure
[Install]
WantedBy=multi-user.target
EOF
```
