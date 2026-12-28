```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/tomcat-notify.service
[Unit]
Description=Apache Tomcat for notify
After=network.target
[Service]
Type=forking
User=tomcat
ExecStart=/opt/tomcat-notify/bin/startup.sh
ExecStop=/opt/tomcat-notify/bin/shutdown.sh
Restart=on-failure
[Install]
WantedBy=multi-user.target
EOF
```
