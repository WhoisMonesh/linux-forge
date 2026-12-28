```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/tomcat-chat.service
[Unit]
Description=Apache Tomcat for chat
After=network.target
[Service]
Type=forking
User=tomcat
ExecStart=/opt/tomcat-chat/bin/startup.sh
ExecStop=/opt/tomcat-chat/bin/shutdown.sh
Restart=on-failure
[Install]
WantedBy=multi-user.target
EOF
```
