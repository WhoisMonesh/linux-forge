```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/tomcat-mail.service
[Unit]
Description=Apache Tomcat for mail
After=network.target
[Service]
Type=forking
User=tomcat
ExecStart=/opt/tomcat-mail/bin/startup.sh
ExecStop=/opt/tomcat-mail/bin/shutdown.sh
Restart=on-failure
[Install]
WantedBy=multi-user.target
EOF
```
