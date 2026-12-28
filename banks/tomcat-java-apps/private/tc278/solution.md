```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/tomcat-helpdesk.service
[Unit]
Description=Apache Tomcat for helpdesk
After=network.target
[Service]
Type=forking
User=tomcat
ExecStart=/opt/tomcat-helpdesk/bin/startup.sh
ExecStop=/opt/tomcat-helpdesk/bin/shutdown.sh
Restart=on-failure
[Install]
WantedBy=multi-user.target
EOF
```
