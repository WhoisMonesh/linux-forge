```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/tomcat-email.service
[Unit]
Description=Apache Tomcat for email
After=network.target
[Service]
Type=forking
User=tomcat
ExecStart=/opt/tomcat-email/bin/startup.sh
ExecStop=/opt/tomcat-email/bin/shutdown.sh
Restart=on-failure
[Install]
WantedBy=multi-user.target
EOF
```
