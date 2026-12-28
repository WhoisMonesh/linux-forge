```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/tomcat-crm.service
[Unit]
Description=Apache Tomcat for crm
After=network.target
[Service]
Type=forking
User=tomcat
ExecStart=/opt/tomcat-crm/bin/startup.sh
ExecStop=/opt/tomcat-crm/bin/shutdown.sh
Restart=on-failure
[Install]
WantedBy=multi-user.target
EOF
```
